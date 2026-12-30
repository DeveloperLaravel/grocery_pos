import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../domain/entities/analysis.dart';

abstract final class ReportFiles {
  static Future<String?> save(Analysis report, ReportFormat format) async {
    final ext = format.name;
    final bytes = format == ReportFormat.pdf ? await pdf(report) : xlsx(report);
    final path = await FilePicker.saveFile(
      dialogTitle: 'حفظ التقرير',
      fileName: 'report-${DateTime.now().millisecondsSinceEpoch}.$ext',
      type: FileType.custom,
      allowedExtensions: [ext],
      bytes: bytes,
    );
    if (path == null) {
      return null;
    }
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      if (!path.toLowerCase().endsWith('.$ext')) {
        throw FormatException('Expected .$ext');
      }
      await File(path).writeAsBytes(bytes, flush: true);
    }
    return path;
  }

  static Future<Uint8List> pdf(Analysis r) async {
    final font = pw.Font.ttf(
      await rootBundle.load('assets/fonts/cairo/Cairo-Regular.ttf'),
    );
    final doc = pw.Document();
    for (int i = 0; i < r.rows.length || i == 0; i += 12) {
      final rows = [r.columns, ...r.rows.skip(i).take(12)];
      final number = i ~/ 12 + 1;
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: const pw.EdgeInsets.all(24),
          theme: pw.ThemeData.withFont(base: font, bold: font),
          textDirection: pw.TextDirection.rtl,
          build: (_) => pw.Column(
            children: [
              pw.Text('${r.title} • $number'),
              pw.Text(r.note, style: pw.TextStyle(fontSize: 9)),
              pw.SizedBox(height: 10),
              pw.Table(
                border: pw.TableBorder.all(color: PdfColors.grey400),
                children: [
                  for (final row in rows)
                    pw.TableRow(
                      children: [
                        for (final cell in row.reversed)
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(3),
                            child: pw.Text(
                              cell is double
                                  ? cell.toStringAsFixed(3)
                                  : cell.toString(),
                              textDirection: cell is num
                                  ? pw.TextDirection.ltr
                                  : pw.TextDirection.rtl,
                              style: pw.TextStyle(fontSize: 8),
                              maxLines: 2,
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    return doc.save();
  }

  static Uint8List xlsx(Analysis r) {
    final zip = Archive();
    void add(String file, String content) {
      final bytes = utf8.encode(content);
      zip.addFile(ArchiveFile(file, bytes.length, bytes));
    }

    const rel =
        'http://schemas.openxmlformats.org/officeDocument/2006/relationships';
    const sheet = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
    const types = 'application/vnd.openxmlformats-officedocument.spreadsheetml';
    add(
      '[Content_Types].xml',
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="$types.sheet.main+xml"/><Override PartName="/xl/worksheets/sheet1.xml" ContentType="$types.worksheet+xml"/></Types>',
    );
    String link(String type, String path) =>
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="$rel/$type" Target="$path"/></Relationships>';
    add('_rels/.rels', link('officeDocument', 'xl/workbook.xml'));
    add(
      'xl/_rels/workbook.xml.rels',
      link('worksheet', 'worksheets/sheet1.xml'),
    );
    add(
      'xl/workbook.xml',
      '<workbook xmlns="$sheet" xmlns:r="$rel"><sheets><sheet name="التقرير" sheetId="1" r:id="rId1"/></sheets></workbook>',
    );
    final xml = StringBuffer(
      '<worksheet xmlns="$sheet"><sheetViews><sheetView workbookViewId="0" rightToLeft="1"/></sheetViews><cols><col min="1" max="6" width="26" customWidth="1"/></cols><sheetData>',
    );
    for (final row in <ReportRow>[
      [r.title],
      [r.note],
      r.columns,
      ...r.rows,
    ]) {
      xml.write('<row>');
      for (final v in row) {
        final text = const HtmlEscape(HtmlEscapeMode.element).convert(
          v.toString().replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), ''),
        );
        xml.write(
          v is num
              ? '<c><v>$v</v></c>'
              : '<c t="inlineStr"><is><t>$text</t></is></c>',
        );
      }
      xml.write('</row>');
    }
    add(
      'xl/worksheets/sheet1.xml',
      '${xml.toString()}</sheetData></worksheet>',
    );
    return Uint8List.fromList(ZipEncoder().encode(zip));
  }
}

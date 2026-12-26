import 'dart:convert';
import 'dart:io';
import 'package:cryptography/cryptography.dart';
import 'package:license_manager/issuer.dart';

Future<SimpleKeyPair> openVault(Issuer issuer, String expected) async {
  if (!Platform.isWindows || base64Decode(expected).length != 32) {
    throw StateError('Missing public key');
  }
  final result = await Process.run('powershell.exe', [
    '-NoProfile',
    '-NonInteractive',
    '-Command',
    r'''
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Security
$file=Join-Path $env:LOCALAPPDATA 'GroceryPOS-Issuer/password.dpapi'
$bytes=[Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes($file),$null,[Security.Cryptography.DataProtectionScope]::CurrentUser)
try { [Console]::Write([Convert]::ToBase64String($bytes)) } finally { [Array]::Clear($bytes,0,$bytes.Length) }
''',
  ]);
  if (result.exitCode != 0) throw StateError('Windows vault unavailable');
  final file = File(
    '${Platform.environment['LOCALAPPDATA']}/GroceryPOS-Issuer/issuer.vault',
  );
  final pair = await issuer.unlock(
    await file.readAsString(),
    result.stdout as String,
  );
  if (jsonDecode(await issuer.config(pair))['LICENSE_PUBLIC_KEY'] != expected) {
    throw StateError('Public key mismatch');
  }
  return pair;
}

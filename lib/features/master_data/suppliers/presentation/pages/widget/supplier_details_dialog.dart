import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/entities/supplier.dart';

class SupplierDetailsDialog extends StatelessWidget {
  final Supplier supplier;
  final VoidCallback onEdit;
  final VoidCallback onManageProducts;

  const SupplierDetailsDialog({
    super.key,
    required this.supplier,
    required this.onEdit,
    required this.onManageProducts,
  });

  static const Color primary = Color(0xFF087F5B);

  String money(double value) => '${NumberFormat('#,##0.00').format(value)} د.ل';

  Widget _section(
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE6ECE8)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primary, size: 19),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(height: 22),
          ...children,
        ],
      ),
    );
  }

  Widget _info(String label, String? value) {
    if (value == null || value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 650,
          maxHeight: 800,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.person_outline,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      supplier.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _section(
                      'البيانات الأساسية',
                      Icons.person_outline,
                      [
                        _info('رقم المورد', supplier.supplierCode),
                        _info('الاسم', supplier.name),
                        _info('نوع المورد', supplier.supplierType),
                        _info('اسم الشركة', supplier.companyName),
                        _info('المسؤول', supplier.contactPerson),
                        _info('التصنيف', supplier.supplierCategory),
                        _info('المستوى', supplier.supplierLevel),
                        _info(
                          'المورد المفضل',
                          supplier.isPreferred ? 'نعم' : 'لا',
                        ),
                        _info(
                          'الحالة',
                          supplier.isActive ? 'نشط' : 'متوقف',
                        ),
                      ],
                    ),
                    _section(
                      'بيانات الاتصال',
                      Icons.phone_outlined,
                      [
                        _info('الهاتف', supplier.phone),
                        _info('هاتف إضافي', supplier.secondaryPhone),
                        _info('واتساب', supplier.whatsapp),
                        _info('البريد', supplier.email),
                        _info('الموقع', supplier.website),
                      ],
                    ),
                    _section(
                      'العنوان والبيانات القانونية',
                      Icons.location_on_outlined,
                      [
                        _info('الدولة', supplier.country),
                        _info('المدينة', supplier.city),
                        _info('المنطقة', supplier.region),
                        _info('الشارع', supplier.street),
                        _info('العنوان', supplier.address),
                        _info('الرقم الوطني', supplier.nationalId),
                        _info('الرقم الضريبي', supplier.taxNumber),
                        _info(
                          'السجل التجاري',
                          supplier.commercialRegister,
                        ),
                      ],
                    ),
                    _section(
                      'الحسابات والائتمان',
                      Icons.account_balance_wallet_outlined,
                      [
                        _info(
                          'الرصيد الافتتاحي',
                          money(supplier.openingBalance),
                        ),
                        _info(
                          'الرصيد الحالي',
                          money(supplier.currentBalance),
                        ),
                        _info(
                          'حد الائتمان',
                          money(supplier.creditLimit),
                        ),
                        _info(
                          'السماح بالائتمان',
                          supplier.allowCredit ? 'نعم' : 'لا',
                        ),
                        _info(
                          'مدة السداد',
                          '${supplier.paymentTermsDays} يوم',
                        ),
                        _info(
                          'طريقة الدفع',
                          supplier.preferredPaymentMethod,
                        ),
                        _info(
                          'التقييم',
                          '${supplier.rating} / 5',
                        ),
                      ],
                    ),
                    _section(
                      'البيانات المصرفية',
                      Icons.account_balance_outlined,
                      [
                        _info('المصرف', supplier.bankName),
                        _info('الفرع', supplier.bankBranch),
                        _info('صاحب الحساب', supplier.bankAccountName),
                        _info('رقم الحساب', supplier.bankAccountNumber),
                        _info('IBAN', supplier.iban),
                        _info('SWIFT', supplier.swiftCode),
                      ],
                    ),
                    _section(
                      'سجل التعامل',
                      Icons.history,
                      [
                        _info(
                          'آخر عملية شراء',
                          supplier.lastPurchaseAt?.toString(),
                        ),
                        _info(
                          'آخر دفعة',
                          supplier.lastPaymentAt?.toString(),
                        ),
                        _info(
                          'تاريخ الإضافة',
                          supplier.createdAt.toString(),
                        ),
                        _info(
                          'آخر تحديث',
                          supplier.updatedAt.toString(),
                        ),
                        _info('ملاحظات', supplier.notes),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onManageProducts,
                      icon: const Icon(Icons.inventory_2_outlined),
                      label: const Text('إدارة منتجات المورد'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onEdit,
                      style: FilledButton.styleFrom(
                        backgroundColor: primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('تعديل بيانات المورد'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

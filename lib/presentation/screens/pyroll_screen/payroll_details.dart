import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/payroll_bloc/payroll_bloc.dart';
import '../../../data/models/payroll_model.dart';
import '../../../themes.dart';
import '../../widgets/custom_appbar_add.dart';

class PayrollDetailsScreen extends StatefulWidget {
  final PayrollModel payrollModel;

  const PayrollDetailsScreen({super.key, required this.payrollModel});

  @override
  State<PayrollDetailsScreen> createState() => _PayrollDetailsScreenState();
}

class _PayrollDetailsScreenState extends State<PayrollDetailsScreen> {
  late PayrollModel payroll;

  @override
  void initState() {
    super.initState();
    payroll = widget.payrollModel;
  }

  void refreshData(PayrollModel updated) {
    setState(() {
      payroll = updated;
    });
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.darkBlue, size: 22),
          const SizedBox(width: 10),
          Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: const CustomActionAppBar(title: 'Payroll Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 10,
          color: Colors.white,
          shadowColor: Colors.blueGrey.shade100,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Icon(Icons.account_balance_wallet_outlined, size: 72, color: AppColors.darkBlue),
                ),
                const SizedBox(height: 20),
                _buildInfoRow(
                  icon: Icons.payment, // بدلًا من person_outline
                  label: 'Payment',
                  value: payroll.payment.toStringAsFixed(2), // عرض بدقتين عشريتين
                ),
                _buildInfoRow(
                  icon: Icons.attach_money, // بدلًا من person_outline
                  label: 'Allowances',
                  value: payroll.allowances.toStringAsFixed(2),
                ),
                _buildInfoRow(
                  icon: Icons.money_off, // أيقونة تدل على الاستقطاعات
                  label: 'Deductions',
                  value: payroll.deductions.toStringAsFixed(2),
                ),
                _buildInfoRow(
                  icon: Icons.info_outline, // أيقونة للحالة
                  label: 'Status',
                  value: payroll.status,
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

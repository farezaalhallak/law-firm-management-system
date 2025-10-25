import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/payroll_bloc/payroll_bloc.dart';
import '../../blocs/payroll_bloc/payroll_event.dart';

import '../../data/models/payroll_model.dart';
import '../../themes.dart';
import '../screens/pyroll_screen/payroll_details.dart';

class PayrollItem extends StatefulWidget {
  const PayrollItem({super.key, required this.payrollModel});
  final PayrollModel payrollModel;

  @override
  State<PayrollItem> createState() => _PayrollItemState();
}

class _PayrollItemState extends State<PayrollItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: BlocConsumer<PayrollBloc, PayrollState>(
        listener: (context, state) {
          if (state is PayrollSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                content: Text(state.successMsg),
              ),
            );
          } else if (state is PayrollFail) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.redAccent,
                content: Text(state.errMsg),
              ),
            );
          }
        },
        builder: (context, state) {
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: BlocProvider.of<PayrollBloc>(context),
                    child: PayrollDetailsScreen(payrollModel: widget.payrollModel),
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.darkBlue.withOpacity(0.2),
                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Payment: ${widget.payrollModel.payment}",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBlue,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Status: ${widget.payrollModel.status}",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<PayrollBloc>().add(
                          DeletePayrollEvent(payrollId: widget.payrollModel.id),
                        );
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: AppColors.darkBlue,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

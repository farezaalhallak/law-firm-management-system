import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/payroll_bloc/payroll_bloc.dart';
import '../../../blocs/payroll_bloc/payroll_event.dart';

import '../../../themes.dart';
import '../../widgets/custom_appbar_add.dart';
import '../../widgets/payroll_item.dart';

class ListPayrollsScreen extends StatefulWidget {
  const ListPayrollsScreen({super.key});

  @override
  State<ListPayrollsScreen> createState() => _ListPayrollsScreenState();
}

class _ListPayrollsScreenState extends State<ListPayrollsScreen> {
  late PayrollBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = BlocProvider.of<PayrollBloc>(context);
    bloc.add(GetAllPayrollsEvent());
  }

  Future<void> _onRefresh() async {
    bloc.add(GetAllPayrollsEvent());
    await Future.delayed(const Duration(milliseconds: 400));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: CustomActionAppBar(
        title: 'Payrolls',

      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: RefreshIndicator(
          onRefresh: _onRefresh,
          child: BlocBuilder<PayrollBloc, PayrollState>(
            builder: (context, state) {
              if (state is PayrollLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is PayrollFail) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(state.errMsg),
                      ),
                    ),
                  ],
                );
              } else if (state is PayrollListLoaded) {
                final payrollList = state.list;
                if (payrollList.isEmpty) {
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text('No Payrolls Available'),
                        ),
                      ),
                    ],
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: payrollList.length,
                  itemBuilder: (context, index) {
                    return PayrollItem(
                      payrollModel: payrollList[index],
                    );
                  },
                );
              }
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
              );
            },
          ),
        ),
      ),
    );
  }
}

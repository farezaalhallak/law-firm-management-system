import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/furlough_request_bloc/furlough_request_bloc.dart';
import '../../blocs/furlough_request_bloc/furlough_request_event.dart';
import '../../constant.dart';
import '../../data/models/furlough_request_model.dart';
import '../screens/furloughs/furlough_detials_screen.dart';

class FurloughRequestItem extends StatelessWidget {
  const FurloughRequestItem({super.key, required this.furloughModel});
  final FurloughRequestModel furloughModel;

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case "approved":
        return Colors.green;
      case "rejected":
        return Colors.red;
      default:
        return Colors.orange; // pending
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FurloughDetailsScreen(
              furloughModel: furloughModel,
              myRole: myRole,
            ),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // العنوان + زر الحذف
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    furloughModel.userName ?? "Unknown",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      BlocProvider.of<FurloughRequestsBloc>(context).add(
                        DeleteFurloughRequestsEvent(
                            furloughRequestId: furloughModel.id),
                      );
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // السبب
              Text(
                "Cause: ${furloughModel.cause}",
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 8),

              // الحالة مع ديزاين مميز
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _statusColor(furloughModel.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  furloughModel.status,
                  style: TextStyle(
                    color: _statusColor(furloughModel.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

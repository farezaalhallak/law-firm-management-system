import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../blocs/issue_requests_bloc/issue_requests_bloc.dart';
import '../../../data/models/issue_request_model.dart';
import '../issue_request/issue_request_detials_screen.dart';

class IssueRequestActivityList extends StatelessWidget {
  final List<IssueRequestModel> requests;

  const IssueRequestActivityList({super.key, required this.requests});

  String formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} mins ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return DateFormat('dd MMM yyyy').format(dateTime);
    }
  }

  Color getColorForRequest(int index) {
    final colors = [Colors.blue, Colors.red, Colors.orange, Colors.purple, Colors.green];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    if (requests.isEmpty) {
      return const Center(child: Text("No issue requests found."));
    }

    // عرض آخر 3 عناصر فقط
    final lastRequests = requests.length <= 3
        ? requests
        : requests.sublist(requests.length - 3);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Container يتوسع حسب المحتوى
        children: [
          const Text(
            'Latest Issue Requests',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          ...lastRequests.asMap().entries.map((entry) {
            int index = entry.key;
            IssueRequestModel request = entry.value;
            return ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: BlocProvider.of<IssueRequestsBloc>(context),
                      child: IssueRequestDetailsScreen(
                        userModel: request.userModel,
                        issueRequest: request,
                      ),
                    ),
                  ),
                );
              },
              leading: CircleAvatar(
                backgroundColor: getColorForRequest(index),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              title: Text(request.userModel.name),
              subtitle: Text(request.description),
              trailing: Text(
                formatDate(request.createdAt),
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

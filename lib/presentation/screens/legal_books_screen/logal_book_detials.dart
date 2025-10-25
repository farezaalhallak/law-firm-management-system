import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/legal_book_model.dart';
import '../../../themes.dart';

class LegalBookDetailsScreen extends StatefulWidget {
  final LegalBookModel legalBook;

  const LegalBookDetailsScreen({super.key, required this.legalBook});

  @override
  State<LegalBookDetailsScreen> createState() => _LegalBookDetailsScreenState();
}

class _LegalBookDetailsScreenState extends State<LegalBookDetailsScreen> {
  late LegalBookModel legalBook;

  @override
  void initState() {
    super.initState();
    legalBook = widget.legalBook;
  }

  String prepareFullUrl(String value) {
    const String baseUrl = 'http://192.168.1.10:8000/storage/legal_books/';
    if (value.startsWith('http')) {
      return value;
    } else {
      return '$baseUrl$value';
    }
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    bool isLink = false,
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
            child: isLink
                ? GestureDetector(
              onTap: () async {
                if (value.isEmpty) return;
                final uri = Uri.parse(prepareFullUrl(value));
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لا يمكن فتح الرابط')),
                  );
                }
              },
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.darkBlue,
                  decoration: TextDecoration.underline,
                  height: 1.3,
                ),
              ),
            )
                : Text(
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
      backgroundColor: Colors.lightBlue.shade50,
      appBar: AppBar(
        title: const Text('تفاصيل الكتاب القانوني'),
        backgroundColor: AppColors.darkBlue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 10,
          color: Colors.white,
          shadowColor: Colors.blueGrey.shade100,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(
                    Icons.menu_book_rounded,
                    size: 72,
                    color: AppColors.darkBlue,
                  ),
                ),
                const SizedBox(height: 20),
                _buildInfoRow(
                  icon: Icons.title,
                  label: 'عنوان الكتاب',
                  value: legalBook.bookTitle,
                ),
                _buildInfoRow(
                  icon: Icons.picture_as_pdf,
                  label: 'رابط الكتاب',
                  value: legalBook.book,
                  isLink: legalBook.book.isNotEmpty,
                ),
                _buildInfoRow(
                  icon: Icons.date_range,
                  label: 'تاريخ الإنشاء',
                  value: legalBook.createdAt.toString(),
                ),
                _buildInfoRow(
                  icon: Icons.update,
                  label: 'آخر تعديل',
                  value: legalBook.updatedAt.toString(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

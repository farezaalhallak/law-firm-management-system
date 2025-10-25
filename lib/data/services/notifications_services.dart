import 'dart:convert';
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import '../../../constant.dart'; // يحتوي على myUrl + myToken
import '../../localnotification.dart';

class NotificationsServices {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  /// ✅ تجهيز الهيدرز مع Bearer Token
  Map<String, String> _headers() {
    return {
      'Accept': 'application/json',
      'Authorization': (myToken != null && myToken!.isNotEmpty) ? 'Bearer $myToken' : '',
      'Content-Type': 'application/json',
    };
  }

  /// 🔄 التعامل مع الإشعارات في الخلفية
  Future<void> handleBackgroundMessage(RemoteMessage message) async {
    print('🔄 Background Message Received');
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');
    print('Payload: ${message.data}');
  }

  /// 🚀 تهيئة الإشعارات
  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();

    final String? fcmToken = await _firebaseMessaging.getToken();
    print('📱 FCM Token: $fcmToken');

    if (fcmToken != null && myToken != null && myToken!.isNotEmpty) {
      final result = await sendFcmTokenToServer(fcmToken);
      print('Send token result: $result');
    } else {
      print('⚠️ لم يتم إرسال FCM token: المستخدم غير مسجل دخول أو myToken فارغ');
    }

    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    // استقبال الرسائل أثناء فتح التطبيق
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📩 Foreground message received:');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Payload: ${message.data}');
      // LocalNotificationService.showNotification(message); // عرض إشعار محلي
    });

    // عندما يفتح المستخدم التطبيق من خلال الإشعار
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('📲 App opened via notification');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
    });
  }

  /// 📤 إرسال FCM token للسيرفر
  Future<String> sendFcmTokenToServer(String fcmToken) async {
    if (myToken == null || myToken!.isEmpty) {
      return 'failed: user not authenticated';
    }

    final Uri url = Uri.parse('${myUrl}save-fcm-token');
    final body = json.encode({'fcm_token': fcmToken});

    try {
      final response = await http.post(url, headers: _headers(), body: body);
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      final jsonResponse = json.decode(response.body);
      if (response.statusCode == 200 && jsonResponse['message'] != null) {
        return jsonResponse['message'];
      } else if (response.statusCode == 401) {
        return 'failed: unauthorized, check your Bearer token';
      } else {
        return 'failed: ${jsonResponse['message'] ?? response.reasonPhrase}';
      }
    } catch (e) {
      print('Error sending FCM token: $e');
      return 'failed: $e';
    }
  }

  /// 📥 جلب جميع الإشعارات
  Future<List> getAllNotifications() async {
    if (myToken == null || myToken!.isEmpty) return [];

    final Uri url = Uri.parse('${myUrl}notifications');
    try {
      final response = await http.get(url, headers: _headers());
      final jsonResponse = json.decode(response.body);
      print('Notifications response: $jsonResponse');

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        return jsonResponse['data'] ?? [];
      }
      return [];
    } catch (e) {
      print('Error fetching notifications: $e');
      return [];
    }
  }

  /// 📥 جلب الإشعارات الغير مقروءة
  Future<List> getUnreadNotifications() async {
    if (myToken == null || myToken!.isEmpty) return [];

    final Uri url = Uri.parse('${myUrl}notifications/unread');
    try {
      final response = await http.get(url, headers: _headers());
      final jsonResponse = json.decode(response.body);
      print('Unread notifications response: $jsonResponse');

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        return jsonResponse['data'] ?? [];
      }
      return [];
    } catch (e) {
      print('Error fetching unread notifications: $e');
      return [];
    }
  }

  /// 🗑️ حذف إشعار
  Future<String> deleteNotification(String notificationId) async {
    if (myToken == null || myToken!.isEmpty) return 'failed: user not authenticated';

    final Uri url = Uri.parse('${myUrl}notifications/$notificationId');
    try {
      final response = await http.delete(url, headers: _headers());
      final jsonResponse = json.decode(response.body);
      print('Delete notification response: $jsonResponse');

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        return jsonResponse['message'];
      }
      return 'failed: ${jsonResponse['message'] ?? response.reasonPhrase}';
    } catch (e) {
      print('Error deleting notification: $e');
      return 'failed: $e';
    }
  }

  /// ✅ تعليم إشعار كمقروء
  Future<String> markNotificationRead(String notificationId) async {
    if (myToken == null || myToken!.isEmpty) return 'failed: user not authenticated';

    final Uri url = Uri.parse('${myUrl}notifications/mark-one/$notificationId');
    try {
      final response = await http.post(url, headers: _headers());
      final jsonResponse = json.decode(response.body);
      print('Mark notification read response: $jsonResponse');

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        return jsonResponse['message'];
      }
      return 'failed: ${jsonResponse['message'] ?? response.reasonPhrase}';
    } catch (e) {
      print('Error marking notification as read: $e');
      return 'failed: $e';
    }
  }

  /// ✅ تعليم كل الإشعارات كمقروءة
  Future<String> markAllNotificationRead() async {
    if (myToken == null || myToken!.isEmpty) return 'failed: user not authenticated';

    final Uri url = Uri.parse('${myUrl}notifications/mark-all');
    try {
      final response = await http.post(url, headers: _headers());
      final jsonResponse = json.decode(response.body);
      print('Mark all notifications read response: $jsonResponse');

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        return jsonResponse['message'];
      }
      return 'failed: ${jsonResponse['message'] ?? response.reasonPhrase}';
    } catch (e) {
      print('Error marking all notifications as read: $e');
      return 'failed: $e';
    }
  }
}

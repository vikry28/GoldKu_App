import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/pagination_result.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../models/notification_model.dart';

class FirebaseNotificationRepository implements NotificationRepository {
  final FirebaseFirestore _firestore;

  FirebaseNotificationRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<List<NotificationEntity>> watchNotifications(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .orderBy('timestamp', descending: true)
        .limit(20) // Keep stream lightweight
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return NotificationModel.fromJson(doc.data(), doc.id);
          }).toList();
        });
  }

  @override
  Future<PaginationResult<NotificationEntity>> getNotificationsPaginated(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  }) async {
    Query query = _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .orderBy('timestamp', descending: true)
        .limit(limit);

    if (lastDocument != null && lastDocument is DocumentSnapshot) {
      query = query.startAfterDocument(lastDocument);
    }

    final snapshot = await query.get();
    final items = snapshot.docs.map((doc) {
      return NotificationModel.fromJson(
        doc.data() as Map<String, dynamic>,
        doc.id,
      );
    }).toList();

    return PaginationResult(
      items: items,
      lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
      hasMore: items.length == limit,
    );
  }

  @override
  Future<void> markAsRead(String userId, String notificationId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .doc(notificationId)
        .update({'isRead': true});
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    final batch = _firestore.batch();
    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }

  @override
  Future<void> deleteNotification(String userId, String notificationId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .doc(notificationId)
        .delete();
  }

  @override
  Future<void> addNotification(
    String userId,
    NotificationEntity notification,
  ) async {
    final model = NotificationModel(
      id: '',
      title: notification.title,
      body: notification.body,
      timestamp: notification.timestamp,
      type: notification.type,
      data: notification.data,
      isRead: false,
    );
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications')
        .add(model.toJson());
  }
}

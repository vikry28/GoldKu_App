import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/user_model.dart';

abstract class AccountRemoteDataSource {
  Future<UserModel?> getUserProfile(String uid);
  Future<void> updateUserProfile(UserModel user);
  Future<void> deleteAccount(String uid);
  Future<String> uploadProfilePhoto(String uid, String filePath);
  Future<void> deleteProfilePhoto(String uid);
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final FirebaseFirestore _firestore;

  AccountRemoteDataSourceImpl(this._firestore);

  @override
  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromJson(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> updateUserProfile(UserModel user) async {
    await _firestore
        .collection('users')
        .doc(user.id)
        .set(user.toJson(), SetOptions(merge: true));
  }

  @override
  Future<void> deleteAccount(String uid) async {
    final batch = _firestore.batch();
    batch.delete(_firestore.collection('users').doc(uid));
    batch.delete(_firestore.collection('wallets').doc(uid));
    batch.delete(_firestore.collection('portfolios').doc(uid));
    await batch.commit();
  }

  @override
  Future<String> uploadProfilePhoto(String uid, String filePath) async {
    try {
      final file = File(filePath);
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('profile_photos')
          .child('$uid.jpg');

      final uploadTask = await storageRef.putFile(file);
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      throw Exception('Failed to upload profile photo: $e');
    }
  }

  @override
  Future<void> deleteProfilePhoto(String uid) async {
    try {
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('profile_photos')
          .child('$uid.jpg');
      await storageRef.delete();
    } catch (e) {
      // If file doesn't exist, we don't need to throw error
      if (!e.toString().contains('object-not-found')) {
        rethrow;
      }
    }
  }
}

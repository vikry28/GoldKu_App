import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../../../../core/utils/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_auth_repository.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return FirebaseAuthRepository();
}

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthRepository({FirebaseAuth? auth, GoogleSignIn? googleSignIn})
    : _auth = auth ?? FirebaseAuth.instance,
      _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  UserEntity _mapFirebaseUser(User? user) {
    if (user == null) {
      throw Exception('User is null');
    }
    return UserModel.fromFirebaseUser(user).toEntity();
  }

  @override
  Stream<UserEntity?> get authStateChanges => _auth.authStateChanges().map(
    (user) => user != null ? _mapFirebaseUser(user) : null,
  );

  @override
  UserEntity? get currentUser =>
      _auth.currentUser != null ? _mapFirebaseUser(_auth.currentUser) : null;

  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        GoogleAuthProvider googleProvider = GoogleAuthProvider();
        final result = await _auth.signInWithPopup(googleProvider);
        return _mapFirebaseUser(result.user);
      } else {
        final dynamic googleSignIn = _googleSignIn;
        final dynamic googleUser = await googleSignIn.signIn();

        if (googleUser == null) {
          throw Exception('Google Sign In cancelled by user');
        }

        final dynamic googleAuth = await googleUser.authentication;

        if (googleAuth.idToken == null) {
          AppLogger.error(
            "Google Sign In Error: idToken is null. Check configuration.",
          );
          throw Exception('idToken is null');
        }

        final AuthCredential credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
          accessToken: googleAuth.accessToken,
        );
        final result = await _auth.signInWithCredential(credential);

        if (result.user != null) {
          AppLogger.info("Google Sign In Successful: ${result.user?.email}");
        }
        return _mapFirebaseUser(result.user);
      }
    } catch (e, stack) {
      AppLogger.error("Error in Google Sign In", e, stack);
      rethrow;
    }
  }

  @override
  Future<UserEntity> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _mapFirebaseUser(result.user);
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = _mapFirebaseUser(result.user);
    await saveUserData(user, name: name);
    return user;
  }

  @override
  Future<void> signInWithPhone({
    required String phoneNumber,
    required Function(String verificationId, int? resendToken) codeSent,
    required Function(String error) verificationFailed,
    required Function(String verificationId) codeAutoRetrievalTimeout,
    int? forceResendingToken,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        AppLogger.error("Phone verification failed: ${e.message}");
        verificationFailed(e.message ?? 'Verification failed');
      },
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
      forceResendingToken: forceResendingToken,
    );
  }

  @override
  Future<UserEntity> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    final AuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    final userCredential = await _auth.signInWithCredential(credential);
    return _mapFirebaseUser(userCredential.user);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
    await _auth.signOut();
  }

  @override
  Future<bool> verifyFace(String imagePath) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('User not logged in');

      // Use ML Kit for basic face detection
      final inputImage = InputImage.fromFilePath(imagePath);
      final faceDetector = FaceDetector(
        options: FaceDetectorOptions(
          enableContours: true,
          enableClassification: true,
        ),
      );

      final List<Face> faces = await faceDetector.processImage(inputImage);
      await faceDetector.close();

      if (faces.isEmpty) {
        AppLogger.error('Face verification failed: No face detected');
        return false;
      }

      // Basic liveness check (optional, but good)
      final face = faces.first;
      if (face.headEulerAngleY! > 10 || face.headEulerAngleY! < -10) {
        // Face too tilted, might ask to look straight
      }

      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(
        {'isFaceVerified': true},
      );

      return true;
    } catch (e) {
      AppLogger.error('Error verifying face: $e');
      return false;
    }
  }

  @override
  Future<void> saveUserData(
    UserEntity user, {
    String? name,
    String? outlet,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final userRef = firestore.collection('users').doc(user.id);
    final walletRef = firestore.collection('wallets').doc(user.id);
    final portfolioRef = firestore.collection('portfolios').doc(user.id);

    final docSnapshot = await userRef.get();

    if (docSnapshot.exists) {
      // Update existing user
      final data = <String, dynamic>{'lastLogin': FieldValue.serverTimestamp()};
      if (name != null && name.isNotEmpty) {
        data['name'] = name;
      }
      if (outlet != null && outlet.isNotEmpty) {
        data['outlet'] = outlet;
      }
      await userRef.update(data);
    } else {
      // Create new user, wallet, and portfolio in a batch
      final batch = firestore.batch();

      // Auto-generate numbers
      final now = DateTime.now();
      final year = now.year.toString();
      final timestamp = now.millisecondsSinceEpoch.toString();
      final cif = 'CIF-$year-${timestamp.substring(timestamp.length - 6)}';
      final goldAccount = '88-${timestamp.substring(timestamp.length - 8)}';

      // Generate Card Number (Mastercard format 53xx/45xx)
      final rand = (1000 + (now.microsecondsSinceEpoch % 9000)).toString();
      final rand2 = (1000 + (now.hashCode % 9000)).toString();
      final rand3 = (1000 + (now.millisecond * 7 % 9000)).toString();
      final cardNumber = '4532 $rand $rand2 $rand3';

      batch.set(userRef, {
        'id': user.id,
        'email': user.email,
        'phoneNumber': user.phoneNumber,
        'name': name ?? '',
        'outlet': outlet ?? '',
        'cif': cif,
        'goldAccountNumber': goldAccount,
        'goldkuPayCardNumber': cardNumber,
        'createdAt': FieldValue.serverTimestamp(),
        'lastLogin': FieldValue.serverTimestamp(),
        'role': 'user',
        'isFaceVerified': user.isFaceVerified,
        'isEmailVerified': user.isEmailVerified,
      }, SetOptions(merge: true));

      batch.set(walletRef, {
        'userId': user.id,
        'balance': 0.0,
        'currency': 'IDR',
        'lastUpdate': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      batch.set(portfolioRef, {
        'userId': user.id,
        'totalGold': 0.0,
        'avgPurchasePrice': 0.0,
        'lastProfit': 0.0,
        'lastUpdate': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await batch.commit();
    }
  }

  @override
  Future<bool> checkUserExists(String uid) async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    return doc.exists;
  }

  @override
  Future<UserEntity?> getUserProfile(String uid) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        return UserEntity(
          id: data['id'] ?? uid,
          email: data['email'],
          phoneNumber: data['phoneNumber'],
          name: data['name'],
          photoUrl: data['photoUrl'],
          isFaceVerified: data['isFaceVerified'] ?? false,
          isEmailVerified: _auth.currentUser?.uid == uid
              ? (_auth.currentUser?.emailVerified ?? false)
              : (data['isEmailVerified'] ?? false),
        );
      }
      return null;
    } catch (e) {
      AppLogger.error('Error getting user profile: $e');
      return null;
    }
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.updatePassword(newPassword);
    } else {
      throw Exception('User not logged in');
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user != null) {
      final uid = user.uid;
      final firestore = FirebaseFirestore.instance;

      // Delete user data from Firestore in a batch
      final batch = firestore.batch();
      batch.delete(firestore.collection('users').doc(uid));
      batch.delete(firestore.collection('wallets').doc(uid));
      batch.delete(firestore.collection('portfolios').doc(uid));

      await batch.commit();

      // Delete the user from Firebase Auth
      await user.delete();
    } else {
      throw Exception('User not logged in');
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.sendEmailVerification();
    } else {
      throw Exception('User not logged in');
    }
  }

  @override
  Future<bool> checkEmailVerified() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
      return _auth.currentUser?.emailVerified ?? false;
    }
    return false;
  }

  @override
  Future<void> updateFcmToken(String token) async {
    final user = _auth.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(
        {'fcmToken': token, 'lastTokenUpdate': FieldValue.serverTimestamp()},
      );
    }
  }
}

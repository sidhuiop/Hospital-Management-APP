import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ── Collections ───────────────────────────────────────────────────────────
  CollectionReference get _users    => _firestore.collection('users');
  CollectionReference get _patients => _firestore.collection('patients');
  CollectionReference get _doctors  => _firestore.collection('doctors');
  CollectionReference get _staff    => _firestore.collection('staff');

  // ── Create user document ──────────────────────────────────────────────────
  Future<void> createUserDocument(UserModel user) async {
    try {
      await _users.doc(user.uid).set(user.toMap());
    } on FirebaseException catch (e) {
      throw FirestoreException(
        'Failed to create user profile: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw FirestoreException('Failed to create user profile. Please try again.');
    }
  }

  // ── Create role-specific document ─────────────────────────────────────────
  Future<void> createRoleDocument(UserModel user) async {
    try {
      switch (user.role) {
        case UserRole.patient:
          final patient = PatientModel(uid: user.uid, userId: user.uid);
          await _patients.doc(user.uid).set(patient.toMap());
          break;
        case UserRole.doctor:
          final doctor = DoctorModel(uid: user.uid, userId: user.uid);
          await _doctors.doc(user.uid).set(doctor.toMap());
          break;
        case UserRole.staff:
          final staff = StaffModel(uid: user.uid, userId: user.uid);
          await _staff.doc(user.uid).set(staff.toMap());
          break;
      }
    } on FirebaseException catch (e) {
      throw FirestoreException(
        'Failed to create role profile: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw FirestoreException('Failed to create role profile. Please try again.');
    }
  }

  // ── Fetch user document ───────────────────────────────────────────────────
  /// Returns null if document does not exist.
  /// Throws [FirebaseException] directly so AuthService can catch it properly.
  Future<UserModel?> getUserById(String uid) async {
    // ✅ DO NOT wrap in try/catch here — let FirebaseException propagate
    // so AuthService.signInWithEmailAndPassword can handle it correctly.
    final doc = await _users.doc(uid).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>, uid);
    }
    return null;
  }

  // ── Update user document ──────────────────────────────────────────────────
  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    try {
      await _users.doc(uid).update(data);
    } on FirebaseException catch (e) {
      throw FirestoreException(
        'Failed to update user: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw FirestoreException('Failed to update user. Please try again.');
    }
  }

  // ── Update role-specific document ─────────────────────────────────────────
  Future<void> updateRoleDocument(
      String uid,
      UserRole role,
      Map<String, dynamic> data,
      ) async {
    try {
      final collection = _collectionForRole(role);
      await collection.doc(uid).update(data);
    } on FirebaseException catch (e) {
      throw FirestoreException(
        'Failed to update profile: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw FirestoreException('Failed to update profile. Please try again.');
    }
  }

  // ── Get role-specific document ────────────────────────────────────────────
  Future<Map<String, dynamic>?> getRoleDocument(
      String uid,
      UserRole role,
      ) async {
    try {
      final doc = await _collectionForRole(role).doc(uid).get();
      if (doc.exists) return doc.data() as Map<String, dynamic>?;
      return null;
    } on FirebaseException catch (e) {
      throw FirestoreException(
        'Failed to fetch role data: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw FirestoreException('Failed to fetch role data. Please try again.');
    }
  }

  // ── Stream user document ──────────────────────────────────────────────────
  Stream<UserModel?> userStream(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, uid);
      }
      return null;
    });
  }

  // ── Helper ────────────────────────────────────────────────────────────────
  CollectionReference _collectionForRole(UserRole role) {
    switch (role) {
      case UserRole.patient:
        return _patients;
      case UserRole.doctor:
        return _doctors;
      case UserRole.staff:
        return _staff;
    }
  }
}

// ── FirestoreException ────────────────────────────────────────────────────────
class FirestoreException implements Exception {
  final String message;
  const FirestoreException(this.message);

  @override
  String toString() => message;
}
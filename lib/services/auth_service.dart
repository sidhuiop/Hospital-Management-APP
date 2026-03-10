import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firestore_service.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Register ──────────────────────────────────────────────────────────────
  Future<UserModel> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final firebaseUser = credential.user!;
      await firebaseUser.updateDisplayName(fullName.trim());

      final userModel = UserModel(
        uid: firebaseUser.uid,
        email: email.trim(),
        fullName: fullName.trim(),
        phone: phone.trim(),
        role: role,
        createdAt: DateTime.now(),
      );

      await _firestoreService.createUserDocument(userModel);
      await _firestoreService.createRoleDocument(userModel);

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseAuthError(e.code));
    } on FirebaseException catch (e) {
      throw AuthException(
          'Profile setup failed: ${e.message ?? 'Please try again.'}');
    } on FirestoreException catch (e) {
      throw AuthException('Profile setup failed: ${e.message}');
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Registration failed: ${e.toString()}');
    }
  }

  // ── Sign In ───────────────────────────────────────────────────────────────
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      // Step 1: Firebase Auth sign-in
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final firebaseUser = credential.user!;

      // Step 2: Fetch Firestore user document — catch ALL error types
      UserModel? userModel;
      try {
        userModel = await _firestoreService.getUserById(firebaseUser.uid);
      } on FirebaseException catch (e) {
        await _auth.signOut();
        throw AuthException(
            'Could not load profile: ${e.message ?? 'Check your connection.'}');
      } on FirestoreException catch (e) {
        await _auth.signOut();
        throw AuthException('Could not load profile: ${e.message}');
      } catch (e) {
        await _auth.signOut();
        throw AuthException('Could not load profile: ${e.toString()}');
      }

      // Step 3: Auto-recover if Firestore doc is missing
      if (userModel == null) {
        final recovered = UserModel(
          uid: firebaseUser.uid,
          email: firebaseUser.email ?? email.trim(),
          fullName: firebaseUser.displayName ?? 'User',
          phone: firebaseUser.phoneNumber ?? '',
          role: UserRole.patient,
          createdAt: DateTime.now(),
        );
        try {
          await _firestoreService.createUserDocument(recovered);
          await _firestoreService.createRoleDocument(recovered);
          return recovered;
        } catch (e) {
          await _auth.signOut();
          throw AuthException('Profile not found. Please register again.');
        }
      }

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseAuthError(e.code));
    } on AuthException {
      rethrow;
    } catch (e) {
      // Now shows the REAL error message instead of generic "Login failed"
      throw AuthException('Login error: ${e.toString()}');
    }
  }

  // ── Sign Out ──────────────────────────────────────────────────────────────
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // ── Password Reset ────────────────────────────────────────────────────────
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseAuthError(e.code));
    } catch (e) {
      throw AuthException('Failed to send reset email. Please try again.');
    }
  }

  // ── Get Current User Model ────────────────────────────────────────────────
  Future<UserModel?> getCurrentUserModel() async {
    final firebaseUser = currentUser;
    if (firebaseUser == null) return null;
    try {
      return await _firestoreService.getUserById(firebaseUser.uid);
    } catch (_) {
      return null;
    }
  }

  // ── Firebase Error Mapping ────────────────────────────────────────────────
  String _mapFirebaseAuthError(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Incorrect email or password. Please check and try again.';
      case 'user-not-found':
        return 'No account found with this email. Please register first.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'email-already-in-use':
        return 'An account already exists with this email. Try signing in.';
      case 'weak-password':
        return 'Password must be at least 6 characters long.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please wait a few minutes.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled. Contact support.';
      case 'requires-recent-login':
        return 'Please sign out and sign back in to continue.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with a different sign-in method.';
      default:
        return 'Authentication error ($code). Please try again.';
    }
  }
}

// ── AuthException ─────────────────────────────────────────────────────────────
class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}
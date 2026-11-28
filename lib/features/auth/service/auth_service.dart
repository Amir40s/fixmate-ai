import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixmate_ai/features/auth/model/user_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _googleInitialized = false;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Future<void> _initializeGoogle() async {
    if (_googleInitialized) return;
    await _googleSignIn.initialize(
      clientId: '789340739205-0ehh15u4844t36aprbio5ejdi1mh18p2.apps.googleusercontent.com',
    );
    _googleInitialized = true;
  }

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    return _ensureUserProfile(credential.user!);
  }

  Future<UserModel> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final firebaseUser = credential.user!;
    await firebaseUser.updateDisplayName(name.trim());

    final user = UserModel(
      id: firebaseUser.uid,
      name: name.trim(),
      email: firebaseUser.email ?? email.trim(),
      createdAt: DateTime.now(),
    );

    await _users.doc(firebaseUser.uid).set(user.toJson());
    return user;
  }

  Future<UserModel> googleSignIn() async {
    await _initializeGoogle();

    final googleUser = await _googleSignIn.authenticate();
    final googleAuth = googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final result = await _auth.signInWithCredential(credential);
    return _ensureUserProfile(result.user!);
  }

  Future<UserModel> _ensureUserProfile(User firebaseUser) async {
    final docRef = _users.doc(firebaseUser.uid);
    final doc = await docRef.get();

    if (doc.exists && doc.data() != null) {
      return UserModel.fromJson(doc.data()!);
    }

    final user = UserModel(
      id: firebaseUser.uid,
      name: firebaseUser.displayName ?? '',
      email: firebaseUser.email ?? '',
      createdAt: DateTime.now(),
    );

    await docRef.set(user.toJson());
    return user;
  }

  Future<void> logout() async {
    await _auth.signOut();
    if (_googleInitialized) {
      await _googleSignIn.signOut();
    }
  }

  Future<void> forgotPassword({required String email}) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<UserModel?> getCurrentUser() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;
    return _ensureUserProfile(firebaseUser);
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

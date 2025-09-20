import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class UserRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  UserRepository({FirebaseAuth? firebaseAuth, GoogleSignIn? googleSignIn})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  Future<User?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null; // cancelled

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCred = await _firebaseAuth.signInWithCredential(credential);
    return userCred.user;
  }

  Future<User?> signInWithCredentials(String email, String password) async {
    final userCred = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCred.user;
  }

  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }

  Future<bool> get isSignedIn async {
    return _firebaseAuth.currentUser != null;
  }

  Future<User?> signUp({
  required String email,
  required String password,
  required String displayName,
}) async {
  final userCred = await _firebaseAuth.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );

  // Update profile with displayName
  await userCred.user?.updateDisplayName(displayName);

  return userCred.user;
}

  Future<String?> getUser() async {
    final user = _firebaseAuth.currentUser;
    return user?.displayName ?? user?.email;
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService(this._auth);
  final FirebaseAuth _auth;

  Stream<User?> get authState => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<UserCredential> signInWithEmail(String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> registerWithEmail(String email, String password) {
    return _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> sendReset(String email) => _auth.sendPasswordResetEmail(email: email);

  Future<UserCredential> signInWithGoogle() async {
    final account = await GoogleSignIn().signIn();
    final auth = await account?.authentication;
    final credential = GoogleAuthProvider.credential(accessToken: auth?.accessToken, idToken: auth?.idToken);
    return _auth.signInWithCredential(credential);
  }

  Future<void> signOut() => _auth.signOut();
}

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  User? currentUser() => _auth.currentUser;

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async{
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
  })async{
    return _auth.createUserWithEmailAndPassword(email: email, password: password);
  }


  Future<void> signOut() async{
    await _auth.signOut();
  }
}
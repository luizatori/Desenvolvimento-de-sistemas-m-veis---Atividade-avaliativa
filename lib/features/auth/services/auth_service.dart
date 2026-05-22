import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Future<User?> registerWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      print("Erro específico do Firebase no Cadastro: ${e.code}");
      throw e; 
    } catch (e) {
      print("Erro genérico no cadastro: ${e.toString()}");
      throw e;
    }
  }

  Future<User?> loginWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      print("Erro específico do Firebase no Login: ${e.code}");
      throw e; 
    } catch (e) {
      print("Erro genérico no login: ${e.toString()}");
      throw e;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
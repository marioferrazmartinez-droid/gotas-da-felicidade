import 'package:firebase_auth/firebase_auth.dart';
import 'custom_auth_exception.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// 🔹 Stream para ouvir mudanças no estado do usuário (login/logout)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// 🔹 Retorna o usuário atual
  User? get currentUser => _auth.currentUser;

  /// 🔹 Verifica se há um usuário logado
  bool get isUserLoggedIn => _auth.currentUser != null;

  /// 🔹 Registrar novo usuário
  Future<void> registerUser(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw CustomAuthException.fromFirebaseAuthException(e);
    } catch (_) {
      throw const CustomAuthException('unknown_error');
    }
  }

  /// 🔹 Fazer login com e-mail e senha
  Future<void> loginUser(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw CustomAuthException.fromFirebaseAuthException(e);
    } catch (_) {
      throw const CustomAuthException('unknown_error');
    }
  }

  /// 🔹 Fazer logout
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {
      throw const CustomAuthException('logout_failed');
    }
  }
}

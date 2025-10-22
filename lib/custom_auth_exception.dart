import 'package:firebase_auth/firebase_auth.dart';

class CustomAuthException implements Exception {
  final String key;
  final String message;

  const CustomAuthException(this.key, [this.message = 'Ocorreu um erro.']);

  /// 🔹 Traduz os erros do FirebaseAuth para mensagens compreensíveis
  factory CustomAuthException.fromFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return const CustomAuthException(
          'invalid_email',
          'E-mail inválido.',
        );
      case 'user-disabled':
        return const CustomAuthException(
          'user_disabled',
          'Usuário desativado.',
        );
      case 'user-not-found':
        return const CustomAuthException(
          'user_not_found',
          'Usuário não encontrado.',
        );
      case 'wrong-password':
        return const CustomAuthException(
          'wrong_password',
          'Senha incorreta.',
        );
      case 'email-already-in-use':
        return const CustomAuthException(
          'email_in_use',
          'E-mail já está sendo usado.',
        );
      case 'weak-password':
        return const CustomAuthException(
          'weak_password',
          'A senha deve ter pelo menos 6 caracteres.',
        );
      default:
        return CustomAuthException(
          e.code,
          'Erro de autenticação (${e.code}).',
        );
    }
  }

  @override
  String toString() => message;
}

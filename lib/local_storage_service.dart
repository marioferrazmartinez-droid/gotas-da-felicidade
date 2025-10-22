import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'message_model.dart';

/// Persistência simples com SharedPreferences.
class LocalStorageService {
  static const _messagesKey = 'messages';
  static const _themeKey = 'dark_mode';
  static const _lastGeneratedKey = 'last_generated_date';

  Future<void> init() async {
    await SharedPreferences.getInstance();
  }

  // ===== Mensagens =====
  Future<List<Message>> loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_messagesKey);
    if (raw == null) return [];
    try {
      final List list = jsonDecode(raw);
      return list.map((e) => Message.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveMessages(List<Message> messages) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(messages.map((e) => e.toJson()).toList());
    await prefs.setString(_messagesKey, raw);
  }

  // ===== Tema =====
  Future<bool> isDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, value);
  }

  // ===== Controle de geração (opcional) =====
  Future<void> setLastGeneratedDate(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastGeneratedKey, date.toIso8601String());
  }

  Future<bool> isMessageGeneratedToday() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDate = prefs.getString(_lastGeneratedKey);
    if (lastDate == null) return false;

    try {
      final date = DateTime.parse(lastDate);
      final now = DateTime.now();
      return date.year == now.year &&
          date.month == now.month &&
          date.day == now.day;
    } catch (_) {
      return false;
    }
  }
}

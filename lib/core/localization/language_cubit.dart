import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageCubit extends Cubit<Locale> {
  static const String _key = 'user_language_code';

  LanguageCubit() : super(const Locale('en')) {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_key) ?? 'en';
      emit(Locale(code));
    } catch (_) {
      emit(const Locale('en'));
    }
  }

  Future<void> toggleLanguage() async {
    final newCode = state.languageCode == 'en' ? 'ar' : 'en';
    emit(Locale(newCode));
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, newCode);
    } catch (_) {}
  }

  bool get isArabic => state.languageCode == 'ar';
}

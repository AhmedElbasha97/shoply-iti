import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../data/datasources/storage_local_data_source.dart';

class LocalizationCubit extends Cubit<Locale> {
  final StorageLocalDataSource storage;

  // Optional fallback locale
  static const Locale defaultLocale = Locale('en');

  LocalizationCubit(this.storage) : super(defaultLocale);

  Future<void> loadLocale() async {
    try {
      final code = await storage.getSavedLocaleCode();
      if (code != null && code.isNotEmpty) {
        emit(Locale(code));
      } else {
        emit(defaultLocale);
      }
    } catch (_) {
      emit(defaultLocale);
    }
  }

  Future<void> toggleLanguage() async {
    final currentCode = state.languageCode;
    final newCode = currentCode == 'en' ? 'ar' : 'en';
    await storage.saveLocaleCode(newCode);
    emit(Locale(newCode));
  }
}

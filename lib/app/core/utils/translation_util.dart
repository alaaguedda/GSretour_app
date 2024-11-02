
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';

class TranslationUtil {
  static Locale? currentLang = Locale('ar');

  static void changeLang({required TranslationLanguages lang}) {
    LocalStorageService.saveData(
        key: StorageKeysConstants.localeLang,
        value: (lang == TranslationLanguages.arabic)
            ? 'ar'
            : (lang == TranslationLanguages.french)
                ? 'fr'
                : 'en',
        type: DataTypes.string);
    Get.updateLocale(Locale((lang == TranslationLanguages.arabic)
        ? 'ar'
        : (lang == TranslationLanguages.french)
            ? 'fr'
            : 'en'));
    currentLang = (lang == TranslationLanguages.arabic)
        ? const Locale('ar')
        : (lang == TranslationLanguages.french)
            ? const Locale('fr')
            : const Locale('en');
  }

  static Future<void> initialize() async {
    if (await LocalStorageService.loadData(
            key: StorageKeysConstants.localeLang, type: DataTypes.string) !=
        null) {
      currentLang = (await LocalStorageService.loadData(
                  key: StorageKeysConstants.localeLang,
                  type: DataTypes.string) ==
              'ar')
          ? const Locale('ar')
          : (await LocalStorageService.loadData(
                      key: StorageKeysConstants.localeLang,
                      type: DataTypes.string) ==
                  'fr')
              ? const Locale('fr')
              : const Locale('en');
    }
  }
}

enum TranslationLanguages {
  english,
  arabic,
  french,
}

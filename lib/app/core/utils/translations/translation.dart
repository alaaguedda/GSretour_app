
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/utils/translations/translations_assets_reader';

class Translation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': TranslationsAssetsReader.en!,
        'ar': TranslationsAssetsReader.ar!,
        'fr': TranslationsAssetsReader.fr!,
      };
}

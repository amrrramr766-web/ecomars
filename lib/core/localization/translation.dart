import 'package:get/get.dart';

class MyTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          '1': 'Choose language',
        },
        'ar_SA': {
          '1': 'اختر اللغة',
        },
      };
}

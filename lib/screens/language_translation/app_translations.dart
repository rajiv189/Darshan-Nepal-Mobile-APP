import 'package:get/get_navigation/src/root/internacionalization.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'title': 'Darshan Nepal',
          'explore': 'Explore',
          'favorites': 'Favorites',
        },
        'ne_NP': {
          'title': 'दर्शन नेपाल',
          'explore': 'अन्वेषण गर्नुहोस्',
          'favorites': 'मनपर्नेहरू',
        },
        'zh_CN': {
          'title': '达尔尚尼泊尔',
          'explore': '探索',
          'favorites': '收藏夹',
        },
      };
}

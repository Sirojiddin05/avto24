import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

enum PetrolTypes {
  ai_100('AI-100', 'PETROL_100'),
  ai_98('AI-98', 'PETROL_98'),
  ai_95('AI-95', 'PETROL_95'),
  ai_92('AI-92', 'PETROL_92'),
  ai_91('AI-91', 'PETROL_91'),
  ai_80('AI-80', 'PETROL_80');

  const PetrolTypes(this.title, this.key);

  final String title;
  final String key;

  static String getTitleFromKey(String key) {
    for (var item in PetrolTypes.values) {
      if (item.key == key) {
        return item.title;
      }
    }
    return '';
  }

  static String getIcon(bool isActive) {
    if (isActive) {
      return AppConstants.icons.selectedGasoline;
    }
    return AppConstants.icons.unselectedGasoline;
  }
}

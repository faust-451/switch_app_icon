
import 'switch_app_icon_platform_interface.dart';

class SwitchAppIcon {
  static Future<void> setupAppIcon({required String iconName, required List<String> iconList}) {
    return SwitchAppIconPlatform.instance.setupAppIcon(iconName, iconList);
  }
}

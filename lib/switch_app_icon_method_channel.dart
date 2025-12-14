import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'switch_app_icon_platform_interface.dart';

/// An implementation of [SwitchAppIconPlatform] that uses method channels.
class MethodChannelSwitchAppIcon extends SwitchAppIconPlatform {

  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('switch_app_icon');

  @override
  Future<bool?> setupAppIcon(String iconName, List<String> iconList) async {
    if (!iconList.contains(iconName)) return false;
    await methodChannel.invokeMethod("setupIconList", iconList);
    final result =
    await methodChannel.invokeMethod<bool>('setupAppIcon', iconName);
    return result;
  }
}

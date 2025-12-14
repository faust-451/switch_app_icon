import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'switch_app_icon_method_channel.dart';

abstract class SwitchAppIconPlatform extends PlatformInterface {
  /// Constructs a SwitchAppIconPlatform.
  SwitchAppIconPlatform() : super(token: _token);

  static final Object _token = Object();

  static SwitchAppIconPlatform _instance = MethodChannelSwitchAppIcon();

  /// The default instance of [SwitchAppIconPlatform] to use.
  ///
  /// Defaults to [MethodChannelSwitchAppIcon].
  static SwitchAppIconPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SwitchAppIconPlatform] when
  /// they register themselves.
  static set instance(SwitchAppIconPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<bool?> setupAppIcon(String iconName, List<String> iconList) {
    throw UnimplementedError('setupAppIcon() has not been implemented.');
  }
}

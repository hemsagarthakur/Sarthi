/// Compile-time configuration. Release builds fail closed without an HTTPS API.
class AppConfig {
  AppConfig({required String apiBaseUrl, required this.isProduction})
    : apiBaseUrl = _validatedUrl(apiBaseUrl, isProduction);

  static const localApiBaseUrl = 'http://localhost:3000';
  static const environmentApiBaseUrl = String.fromEnvironment(
    'SARTHI_API_BASE_URL',
    defaultValue: localApiBaseUrl,
  );
  static const productionBuild = bool.fromEnvironment('dart.vm.product');

  final String apiBaseUrl;
  final bool isProduction;

  factory AppConfig.fromEnvironment() => AppConfig(
    apiBaseUrl: environmentApiBaseUrl,
    isProduction: productionBuild,
  );

  static String _validatedUrl(String value, bool isProduction) {
    final uri = Uri.tryParse(value);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw FormatException('Invalid SARTHI_API_BASE_URL');
    }
    if (isProduction && uri.scheme != 'https') {
      throw StateError('Production API URL must use HTTPS');
    }
    return uri.toString();
  }
}

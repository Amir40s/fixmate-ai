import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  Future<bool> launch(
    String url, {
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) return false;
    return launchUrl(uri, mode: mode);
  }

  Future<bool> launchExternal(String url) {
    return launch(url, mode: LaunchMode.externalApplication);
  }

  Future<bool> launchPhone(String phone) {
    return launch('tel:$phone', mode: LaunchMode.externalApplication);
  }

  Future<bool> launchEmail({
    required String email,
    String? subject,
    String? body,
  }) {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {'subject': ?subject, 'body': ?body},
    );

    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<bool> launchWebsite(String url) {
    final normalizedUrl =
        url.startsWith('http://') || url.startsWith('https://')
        ? url
        : 'https://$url';

    return launchExternal(normalizedUrl);
  }
}

final urlLauncherServiceProvider = Provider<UrlLauncherService>((ref) {
  return UrlLauncherService();
});

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

class ShareService {
  Future<void> shareText({required String text, String? subject}) async {
    await SharePlus.instance.share(ShareParams(text: text, subject: subject));
  }

  Future<void> shareFiles({
    required List<XFile> files,
    String? text,
    String? subject,
  }) async {
    await SharePlus.instance.share(
      ShareParams(files: files, text: text, subject: subject),
    );
  }

  Future<void> shareFile({
    required String filePath,
    String? text,
    String? subject,
  }) async {
    await shareFiles(files: [XFile(filePath)], text: text, subject: subject);
  }
}

final shareServiceProvider = Provider<ShareService>((ref) {
  return ShareService();
});

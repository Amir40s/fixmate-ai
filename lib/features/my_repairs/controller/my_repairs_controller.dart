import 'dart:io';

import 'package:fixmate_ai/features/my_repairs/model/repair_report.dart';
import 'package:fixmate_ai/features/my_repairs/service/cloudinary_service.dart';
import 'package:fixmate_ai/features/my_repairs/service/my_repairs_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyRepairsController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<String?> saveRepair(RepairReport report) async {
    state = const AsyncLoading();

    try {
      var imagePath = report.imagePath;
      if (imagePath != null && imagePath.isNotEmpty) {
        final file = File(imagePath);
        if (file.existsSync()) {
          imagePath = await ref
              .read(cloudinaryServiceProvider)
              .uploadImage(file);
        }
      }
      final updatedReport = RepairReport(
        id: report.id,
        diagnosisTitle: report.diagnosisTitle,
        diagnosisSubtitle: report.diagnosisSubtitle,
        aiSuggestion: report.aiSuggestion,
        confidence: report.confidence,
        howToFix: report.howToFix,
        manualMarkdown: report.manualMarkdown,
        youtubeVideoUrl: report.youtubeVideoUrl,
        imagePath: imagePath,
        createdAt: report.createdAt,
      );

      final id = await ref
          .read(myRepairsServiceProvider)
          .saveRepair(updatedReport);

      state = const AsyncData(null);
      return id;
    } catch (e, st) {
      state = AsyncError(e, st);
      return null;
    }
  }

  Future<bool> deleteRepair(String id) async {
    state = const AsyncLoading();

    try {
      await ref.read(myRepairsServiceProvider).deleteRepair(id);
      state = const AsyncData(null);
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<bool> deleteAllRepairs() async {
    state = const AsyncLoading();

    try {
      await ref.read(myRepairsServiceProvider).deleteAllRepairs();
      state = const AsyncData(null);
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }
}

final myRepairsControllerProvider =
    AsyncNotifierProvider<MyRepairsController, void>(MyRepairsController.new);

final myRepairsStreamProvider = StreamProvider<List<RepairReport>>((ref) {
  return ref.read(myRepairsServiceProvider).getRepairs();
});

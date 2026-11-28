import 'dart:io';

import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/network/service/gemini_service.dart';
import 'package:fixmate_ai/features/problem_scan/model/diagnosis_result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProblemScanState {
  final File? image;
  final String description;
  final bool isDiagnosing;
  final ProblemCategory? category;
  final DiagnosisResult? diagnosisResult;
  final String? error;

  const ProblemScanState({
    this.image,
    this.description = '',
    this.isDiagnosing = false,
    this.category,
    this.diagnosisResult,
    this.error,
  });

  ProblemScanState copyWith({
    File? image,
    String? description,
    bool? isDiagnosing,
    ProblemCategory? category,
    DiagnosisResult? diagnosisResult,
    String? error,
    bool clearImage = false,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return ProblemScanState(
      image: clearImage ? null : image ?? this.image,
      description: description ?? this.description,
      isDiagnosing: isDiagnosing ?? this.isDiagnosing,
      category: category ?? this.category,
      diagnosisResult: clearResult
          ? null
          : diagnosisResult ?? this.diagnosisResult,
      error: clearError ? null : error ?? this.error,
    );
  }
}

class ProblemScanController extends Notifier<ProblemScanState> {
  @override
  ProblemScanState build() => const ProblemScanState();

  void setCategory(ProblemCategory category) {
    state = state.copyWith(
      category: category,
      clearResult: true,
      clearError: true,
    );
  }

  void setImage(File image) {
    state = state.copyWith(image: image, clearResult: true);
  }

  void setDescription(String description) {
    state = state.copyWith(description: description, clearResult: true);
  }

  void clear() {
    state = const ProblemScanState();
  }

  Future<void> diagnose() async {
    if (state.category == null) {
      state = state.copyWith(error: 'Please select a problem category.');
      return;
    }

    if (state.description.trim().isEmpty && state.image == null) {
      state = state.copyWith(
        error: 'Please describe your problem or upload an image.',
      );
      return;
    }

    state = state.copyWith(
      isDiagnosing: true,
      clearError: true,
      clearResult: true,
    );

    try {
      final result = await ref
          .read(geminiServiceProvider)
          .diagnose(
            description: state.description.trim(),
            image: state.image,
            category: state.category!.name,
          );

      state = state.copyWith(diagnosisResult: result);
    } catch (e) {
      state = state.copyWith(
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      state = state.copyWith(isDiagnosing: false);
    }
  }
}

final problemScanControllerProvider =
    NotifierProvider<ProblemScanController, ProblemScanState>(
      ProblemScanController.new,
    );

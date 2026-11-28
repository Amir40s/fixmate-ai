import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingController extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void setPage(int index) {
    state = index;
  }
}

final onboardingControllerProvider =
    NotifierProvider<OnboardingController, int>(() {
      return OnboardingController();
    });

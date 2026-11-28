import 'package:fixmate_ai/features/auth/model/user_models.dart';
import 'package:fixmate_ai/features/auth/service/auth_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthController extends AsyncNotifier<UserModel?> {
  AuthService get _service => ref.read(authServiceProvider);

  @override
  Future<UserModel?> build() {
    return _service.getCurrentUser();
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _service.login(email: email, password: password),
    );
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _service.signup(name: name, email: email, password: password),
    );
  }

  Future<void> googleSignIn() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _service.googleSignIn());
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _service.logout();
      return null;
    });
  }

  Future<void> forgotPassword({required String email}) {
    return _service.forgotPassword(email: email);
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, UserModel?>(AuthController.new);

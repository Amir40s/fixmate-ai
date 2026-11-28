import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:fixmate_ai/core/routes/app_router.dart';
import 'package:fixmate_ai/core/service/app_prefs.dart';
import 'package:fixmate_ai/core/service/remote_config.dart';
import 'package:fixmate_ai/core/theme/app_theme.dart';
import 'package:fixmate_ai/firebase_options.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Hive.initFlutter();
  await Hive.openBox<String>('recent_items');
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [appPrefsProvider.overrideWithValue(AppPrefs(prefs))],
      child: const MyApp(),
    ),
  );
  unawaited(RemoteConfigService.instance.init());
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return AppSystemUiOverlay(
          child: ToastificationWrapper(
            config: const ToastificationConfig(
              maxDescriptionLines: 4,
              maxToastLimit: 1,
            ),
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'FixMate',
              theme: AppTheme.dark,
              routerConfig: router,
            ),
          ),
        );
      },
    );
  }
}

class AppSystemUiOverlay extends StatelessWidget {
  final Widget child;

  const AppSystemUiOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: child,
    );
  }
}

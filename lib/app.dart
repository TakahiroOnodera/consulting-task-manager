import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/router/app_router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    final app = MaterialApp.router(
      title: 'タスク管理',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      routerConfig: router,
    );

    if (kDebugMode) {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Banner(
          message: 'DEBUG',
          location: BannerLocation.bottomEnd,
          child: app,
        ),
      );
    }
    return app;
  }
}

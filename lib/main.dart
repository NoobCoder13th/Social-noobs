import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/const/supa_const.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/utils/custom_loader.dart';
import 'package:social_noobs/features/auth/views/pages/login_page.dart';
import 'package:social_noobs/features/profile/controller/theme_controller.dart';
import 'package:social_noobs/home_page.dart';
import 'package:social_noobs/themes/app_colors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupaConst.url,
    publishableKey: SupaConst.publishableKey,
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final themeString = ref.watch(themeNotifierProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Social Noobs',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.lightBgDark,
        appBarTheme: AppBarThemeData(backgroundColor: AppColors.lightBgDark),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.darkBgLight,
        appBarTheme: AppBarThemeData(backgroundColor: AppColors.darkBg),
      ),
      themeMode: themeString == 'dark' ? ThemeMode.dark : ThemeMode.light,
      home: authState.when(
        data: (AuthState data) {
          final session =
              data.session ?? Supabase.instance.client.auth.currentSession;
          if (session == null) {
            return const LoginPage();
          } else {
            return const HomePage();
          }
        },
        error: (e, s) => const LoginPage(),
        loading: () => const CustomLoader(),
      ),
    );
  }
}

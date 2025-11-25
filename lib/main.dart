import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'providers/auth_provider.dart';
import 'providers/podcast_provider.dart';
import 'providers/audio_provider.dart';
import 'providers/episode_provider.dart';
import 'views/splash_screen.dart';
import 'views/login_screen.dart';
import 'views/podcast_list_screen.dart';
import 'constants/app_colors.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => PodcastProvider()),
            ChangeNotifierProvider(create: (_) => AudioProvider()),
            ChangeNotifierProvider(create: (_) => EpisodeProvider()),
          ],
          child: MaterialApp(
            title: 'Jolly Podcast',
            theme: ThemeData(
              primarySwatch: Colors.green,
              textTheme: GoogleFonts.nunitoTextTheme(),
              visualDensity: VisualDensity.adaptivePlatformDensity,
              scaffoldBackgroundColor: AppColors.darkBackground,
            ),
            home: SplashWrapper(),
            debugShowCheckedModeBanner: false,
          ),
        );
      },
    );
  }
}

class SplashWrapper extends StatefulWidget {
  @override
  _SplashWrapperState createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<SplashWrapper> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  void _initializeApp() async {
    // Show splash for 3 seconds
    await Future.delayed(Duration(seconds: 3));
    
    // Check authentication status
    final auth = Provider.of<AuthProvider>(context, listen: false);
    await auth.checkAuthStatus();
    
    // Navigate based on auth status
    if (auth.isAuthenticated) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => PodcastListScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreen();
  }
}

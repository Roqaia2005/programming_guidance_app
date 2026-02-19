import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/app_router.dart';
import 'package:programming_guidance_app/features/career_quiz/presentation/views/career_quiz_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/views/welcome_view.dart';


void main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: MaterialApp(
        theme: ThemeData(
          textTheme: GoogleFonts.lexendTextTheme(Theme.of(context).textTheme),
        ),
        debugShowCheckedModeBanner: false,
        home: WelcomeView(),
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}

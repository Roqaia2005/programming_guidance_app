import 'package:flutter/material.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/features/auth/presentation/views/login_view.dart';
import 'package:programming_guidance_app/features/auth/presentation/views/signup_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/data/models/course_model.dart';
import 'package:programming_guidance_app/features/auth/presentation/views/career_selection_view.dart';
import 'package:programming_guidance_app/features/career_quiz/presentation/views/career_quiz_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/views/advices_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/views/welcome_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/views/explore_tracks_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/views/course_details_view.dart';


class AppRouter {
  static MaterialPageRoute? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeView());
      case Routes.explore:
        return MaterialPageRoute(builder: (_) => const ExploreTracksView());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case Routes.signup:
        return MaterialPageRoute(builder: (_) => const SignupView());
      case Routes.advices:
        return MaterialPageRoute(builder: (_) => const AdvicesView());
      case Routes.careerSelection:
        return MaterialPageRoute(builder: (_) => const CareerSelectionView());
      case Routes.careerQuiz:
        return MaterialPageRoute(builder: (_) => const CareerQuizScreen());
      case Routes.courseDetails:
        final course = settings.arguments as CourseModel;
        return MaterialPageRoute(
          builder: (_) => CourseDetailsView(course: course),
        );
      default:
        return null;
    }
  }
}

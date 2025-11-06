import 'package:flutter/material.dart';
import 'screens/start_page.dart';
import 'screens/information_page.dart';
import 'screens/questionnaire_page.dart';
import 'screens/loading_page.dart';
import 'screens/result_page.dart';
import 'screens/suggestion_page.dart';
import 'screens/timetable_page.dart';
import 'screens/tie_breaker_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // Route constants
  static const String startRoute = '/';
  static const String informationRoute = '/information';
  static const String questionnaireRoute = '/questionnaire';
  static const String loadingRoute = '/loading';
  static const String resultRoute = '/result';
  static const String suggestionRoute = '/suggestion';
  static const String timetableRoute = '/timetable';
  static const String tieBreakerRoute = '/tiebreaker';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpiderWeb',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      initialRoute: startRoute,
      routes: {
        startRoute: (context) => const StartPage(),
        informationRoute: (context) => const InformationPage(),
        questionnaireRoute: (context) => const QuestionnairePage(),
        loadingRoute: (context) => const LoadingPage(),
        resultRoute: (context) => const ResultPage(),
        suggestionRoute: (context) => const SuggestionPage(),
        timetableRoute: (context) => const TimetablePage(),
        tieBreakerRoute: (context) => const TieBreakerPage(),
      },
      onGenerateRoute: (settings) {
        // Handle any dynamic routes or unknown routes
        switch (settings.name) {
          case startRoute:
            return MaterialPageRoute(
              builder: (context) => const StartPage(),
              settings: settings,
            );
          case informationRoute:
            return MaterialPageRoute(
              builder: (context) => const InformationPage(),
              settings: settings,
            );
          case questionnaireRoute:
            return MaterialPageRoute(
              builder: (context) => const QuestionnairePage(),
              settings: settings,
            );
          case loadingRoute:
            return MaterialPageRoute(
              builder: (context) => const LoadingPage(),
              settings: settings,
            );
          case resultRoute:
            return MaterialPageRoute(
              builder: (context) => const ResultPage(),
              settings: settings,
            );
          case suggestionRoute:
            return MaterialPageRoute(
              builder: (context) => const SuggestionPage(),
              settings: settings,
            );
          case timetableRoute:
            return MaterialPageRoute(
              builder: (context) => const TimetablePage(),
              settings: settings,
            );
          case tieBreakerRoute:
            return MaterialPageRoute(
              builder: (context) => const TieBreakerPage(),
              settings: settings,
            );
          default:
            // Handle unknown routes by redirecting to start page
            return MaterialPageRoute(
              builder: (context) => const StartPage(),
              settings: settings,
            );
        }
      },
    );
  }
}

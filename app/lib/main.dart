import 'package:material_ui/material_ui.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';

import 'kitchen.dart';
import 'pages/home_page.dart';
import 'pages/new_recipe_page.dart';
import 'pages/not_found_page.dart';
import 'pages/recipe_page.dart';
import 'theme.dart';

void main() {
  // Real paths (/r/shakshuka), not /#/r/shakshuka: the server answers any
  // page with index.html.
  usePathUrlStrategy();
  runApp(KitchenApp(kitchen: Kitchen()));
}

class KitchenApp extends StatefulWidget {
  const KitchenApp({super.key, required this.kitchen});

  final Kitchen kitchen;

  @override
  State<KitchenApp> createState() => _KitchenAppState();
}

class _KitchenAppState extends State<KitchenApp> {
  late final _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => HomePage(kitchen: widget.kitchen),
      ),
      GoRoute(
        path: '/new',
        builder: (context, state) => NewRecipePage(kitchen: widget.kitchen),
      ),
      GoRoute(
        path: '/r/:id',
        builder: (context, state) => RecipePage(
          kitchen: widget.kitchen,
          id: state.pathParameters['id']!,
        ),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundPage(),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Dart Kitchen',
      debugShowCheckedModeBanner: false,
      theme: kitchenTheme(),
      routerConfig: _router,
    );
  }
}

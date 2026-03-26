import 'package:crud_basic/presentations/pages/home_page.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static final home = '/';

  static final router = GoRouter(
    initialLocation: home,

    routes: [GoRoute(path: home, builder: (context, state) => HomePage())],
  );
}

import 'package:go_router/go_router.dart';
import 'package:nikey/presentations/pages/home/home_page.dart';
import 'package:nikey/presentations/navigation/navigation_page.dart.dart';
import 'package:nikey/presentations/alaki/pages-alaki.dart';

final router = GoRouter(
  initialLocation: "/home", // صفحه پیش‌فرض اپ
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        return NavigationShell(shell); // BottomNav
      },

      branches: [
        // TAB 1
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/profile",
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),

        // TAB 2
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/search",
              builder: (context, state) => const SearchPage(),
            ),
          ],
        ),

        // TAB 3  ← خانه (پیش‌فرض)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/home",
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),

        // TAB 4
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/chat",
              builder: (context, state) => const ChatPage(),
            ),
          ],
        ),

        // TAB 5
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/shop",
              builder: (context, state) => const ShopPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

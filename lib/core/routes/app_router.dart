import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Pages（注意：这些页面应为“纯内容”组件：不要再各自套 Scaffold）
import '../../features/auth/login_page.dart';
import '../../features/dashboard/dashboard_page.dart';
import '../../features/print/print_page.dart';
import '../../features/print_template/print_template.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login_page',
    routes: [
      GoRoute(
        path: '/login_page',
        name: 'login_page',
        builder: (context, state) => const LoginPage(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            _NavShell(navigationShell: navigationShell),
        branches: [
          // 分支 0：Dashboard
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard_page',
                name: 'dashboard_page',
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          // 分支 1：Print 系
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/print_page',
                name: 'print_page',
                builder: (context, state) => const PrintPage(),
              ),
              GoRoute(
                path: '/print_template',
                name: 'print_template',
                builder: (context, state) => const PrintTemplate(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _NavShell extends StatelessWidget {
  const _NavShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  // 用 GlobalKey 来从底部按钮打开 Drawer
  static final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _goBranch(int index, {bool toRoot = true}) {
    navigationShell.goBranch(index, initialLocation: toRoot);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,

      // 去掉顶部 AppBar，把空间省下来
      // appBar: null,

      // 左侧 Drawer（侧边栏）
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              const DrawerHeader(
                child: Text('Menu', style: TextStyle(fontSize: 20)),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard_outlined),
                title: const Text('Dashboard'),
                selected: navigationShell.currentIndex == 0,
                onTap: () {
                  Navigator.of(context).pop();      // 关 Drawer
                  _goBranch(0, toRoot: true);       // /dashboard_page
                },
              ),
              const Divider(height: 8),
              ListTile(
                leading: const Icon(Icons.print_outlined),
                title: const Text('Print (Home)'),
                selected: navigationShell.currentIndex == 1,
                onTap: () {
                  Navigator.of(context).pop();
                  _goBranch(1, toRoot: true);       // /print_page
                },
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Print Template'),
                onTap: () {
                  Navigator.of(context).pop();
                  _goBranch(1, toRoot: false);      // 保持在打印分支
                  context.go('/print_template');    // 进入模板页
                },
              ),
            ],
          ),
        ),
      ),

      // 主体区域：由 go_router 的壳切换
      body: navigationShell,

      // 底部导航：新增第 3 个“Menu”按钮 → 仅打开 Drawer
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex, // 仍由分支索引控制（不包含“Menu”）
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.print_outlined),
            label: 'Print',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
        onTap: (i) {
          if (i == 0) {
            _goBranch(0, toRoot: true);
          } else if (i == 1) {
            _goBranch(1, toRoot: true);
          } else if (i == 2) {
            // 仅打开 Drawer，不改变 currentIndex
            _scaffoldKey.currentState?.openDrawer();
          }
        },
      ),
    );
  }
}

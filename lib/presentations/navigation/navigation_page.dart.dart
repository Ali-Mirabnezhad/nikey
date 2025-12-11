import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationShell extends StatefulWidget {
  final StatefulNavigationShell shell;
  const NavigationShell(this.shell, {super.key});

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  int get currentIndex => widget.shell.currentIndex;

  void onTap(int index) {
    widget.shell.goBranch(
      index,
      initialLocation: index == currentIndex ? false : true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person), label: "پروفایل"),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.search), label: "جستجو"),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home), label: "خانه"),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.chat_bubble_2), label: "چت"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: "فروشگاه"),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:ibanking_flutter/presentations/pages/auth/change_password_page.dart';
import 'package:ibanking_flutter/presentations/pages/home_page.dart';
import 'package:ibanking_flutter/presentations/pages/message_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/search_page.dart';
import 'package:ibanking_flutter/presentations/pages/setting_page.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNav extends StatefulWidget {
  final Widget child;
  const CustomBottomNav({super.key, required this.child});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int _selectedIndex = 0;

  final List<String> labels = ["Home", "Search", "Message", "Setting"];
  final List<IconData> icons = [
    Icons.home,
    Icons.search,
    Icons.message,
    Icons.settings
  ];
  final List<String> routes = ["/home", "/search", "/message", "/setting"];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith("/home"))
      _selectedIndex = 0;
    else if (location.startsWith("/search"))
      _selectedIndex = 1;
    else if (location.startsWith("/message"))
      _selectedIndex = 2;
    else if (location.startsWith("/setting")) _selectedIndex = 3;

    return Scaffold(
      body: widget.child, // ⬅️ halaman aktif dari router
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(icons.length, (index) {
            final bool isSelected = _selectedIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() => _selectedIndex = index);
                context.go(routes[index]);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 10),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      icons[index],
                      color: isSelected ? Colors.white : Colors.grey,
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 8),
                      Text(
                        labels[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ]
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

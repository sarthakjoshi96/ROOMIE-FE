import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/main_tab_provider.dart';
import '../../home/presentation/home_screen.dart';
import '../../search/presentation/search_screen.dart';
import 'widgets/placeholder_tab.dart';

/// App scaffold with persistent bottom navigation. Tab bodies are kept alive
/// via [IndexedStack]; full-screen pages (results, details) push above it.
class MainShellScreen extends ConsumerWidget {
  const MainShellScreen({super.key});

  static const List<Widget> _tabs = <Widget>[
    HomeScreen(),
    SearchScreen(),
    PlaceholderTab(title: AppStrings.navInbox, icon: Icons.mail_outline_rounded),
    PlaceholderTab(
      title: AppStrings.navWishlist,
      icon: Icons.favorite_border_rounded,
    ),
    PlaceholderTab(
      title: AppStrings.navProfile,
      icon: Icons.person_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int index = ref.watch(mainTabIndexProvider);

    return Scaffold(
      body: IndexedStack(index: index, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (int i) => ref.read(mainTabIndexProvider.notifier).state = i,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: AppStrings.navHome,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search_rounded),
            label: AppStrings.navSearch,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline_rounded),
            activeIcon: Icon(Icons.mail_rounded),
            label: AppStrings.navInbox,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded),
            activeIcon: Icon(Icons.favorite_rounded),
            label: AppStrings.navWishlist,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: AppStrings.navProfile,
          ),
        ],
      ),
    );
  }
}

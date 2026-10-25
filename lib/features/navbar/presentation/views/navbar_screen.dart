import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/features/categories/presentation/views/categories_screen.dart';
import 'package:trade_app/features/chat/presentation/views/chat_list_screen.dart';
import 'package:trade_app/features/home/presentation/views/home_screen.dart';
import 'package:trade_app/features/navbar/presentation/manager/controller/navbar_controller.dart';
import 'package:trade_app/features/postanad/presentation/views/postanad_screen.dart';
import 'package:trade_app/features/profile/presentation/views/profile_screen.dart';

class NavbarScreen extends StatelessWidget {
  const NavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Initialize
    final controller = Get.put(NavbarController());

    final List<NavItemModel> navItems = [
      NavItemModel(
        title: 'Home',
        page: const HomeScreen(),
        unselectedIcon: AppAssets.homeUnselected,
        selectedIcon: AppAssets.homeSelected,
      ),
      NavItemModel(
        title: 'Chat',
        page: const ChatListScreen(),
        unselectedIcon: AppAssets.messageUnSelected,
        selectedIcon: AppAssets.messageSelected,
      ),
      NavItemModel(
        title: 'Category',
        page: const CategoriesScreen(),
        unselectedIcon: AppAssets.categoryUnselected,
        selectedIcon: AppAssets.categorySelected,
      ),
      NavItemModel(
        title: 'Post',
        page: const PostAnAdScreen(),
        unselectedIcon: AppAssets.postUnselected,
        selectedIcon: AppAssets.postSelected,
      ),
      NavItemModel(
        title: 'Profile',
        page: const ProfileScreen(),
        unselectedIcon: AppAssets.profileUnselected,
        selectedIcon: AppAssets.profileSelected,
      ),
    ];

    return Obx(
          () => Scaffold(
        body: navItems[controller.selectedIndex].page,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex,
          onTap: controller.onItemTapped,
          type: BottomNavigationBarType.fixed,
          items: navItems.map((item) {
            return BottomNavigationBarItem(
              icon: CustomImage(imageSrc: item.unselectedIcon),
              activeIcon: CustomImage(imageSrc: item.selectedIcon),
              label: item.title,
            );
          }).toList(),
        ),
      ),
    );
  }
}


class NavItemModel {
  final String title;
  final Widget page;
  final String unselectedIcon;
  final String selectedIcon;

  NavItemModel({
    required this.title,
    required this.page,
    required this.unselectedIcon,
    required this.selectedIcon,
  });
}
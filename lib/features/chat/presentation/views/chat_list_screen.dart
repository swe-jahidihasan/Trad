import 'package:flutter/material.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_list_tile.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notification = [
      {
        "image": AppAssets.kamal,
        "title": "Mike just Messaged You!",
        "subtitle": "Hello,Good morning",
        "time": "12.3PM",
      },
      {
        "image": AppAssets.jamal,
        "title": "Your successfully registered!",
        "subtitle": "Your application is approved successfully",
        "time": "Yesterday",
      },
      {
        "image": AppAssets.jamal,
        "title": "You have a swap request!",
        "subtitle": "Zahid hossain request you to swaw",
        "time": "2/5/2026",
      },
      {
        "image": AppAssets.kamal,
        "title": "Popular products nearby",
        "subtitle": "Smart Television, mobiles, furnitures",
        "time": "Yesterday",
      },
      {
        "image": AppAssets.jamal,
        "title": "Mike just Messaged You!",
        "subtitle": "Hello,Good morning",
        "time": "12.3PM",
      },
      {
        "image": AppAssets.kamal,
        "title": "Mike just Messaged You!",
        "subtitle": "Hello,Good morning",
        "time": "22/5/2026",
      },
    ];
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {

        },
        appBarContent: AppStrings.chat,
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: notification.length,
          itemBuilder: (context, index) {
            final item = notification[index];
            return Column(
              children: [
                CustomListItemTile(
                  imagePath: item["image"],
                  title: item["title"],
                  subtitle: item["subtitle"],
                  time: item["time"],
                  onTap: () {
                    AppRouter.pushNamed('chatScreen');
                  },
                ),
                Divider(thickness: 1, indent: 20, endIndent: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}

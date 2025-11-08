import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';
import 'package:list_app/utils/constants/text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        toolbarHeight: KSize.appBarHieght,
        title: DefaultText(
          text: KText.appName,
          fontSize: KSize.appBarTitleSize,
          fontWeight: FontWeight.w700,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.nights_stay,
              color: Colors.blueGrey[300],
              size: KSize.iconMd,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            KSize.paddingMd,
            KSize.paddingMdX,
            KSize.paddingMd,
            0,
          ),
          child: Column(
            children: [
              Center(
                child: Container(
                  alignment: Alignment.center,
                  child: Column(
                    children: [
                      const SizedBox(height: KSize.defaultSpacingMd),
                      DefaultText(
                        text: "Phone Book is Empty",
                        fontWeight: FontWeight.w600,
                        fontSize: KSize.headingSize,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
          ),
          elevation: 4,
          padding: const EdgeInsets.all(KSize.paddingMd),
          minimumSize: const Size(60, 60),
        ),
        child: Icon(
          Icons.add,
          size: KSize.iconMd, // your custom size constant
        ),
      ),
    );
  }
}

class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.username, required this.phone});

  final String username, phone;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: KSize.paddingMdX),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        ),
        padding: EdgeInsets.symmetric(
          vertical: KSize.paddingMdX,
          horizontal: KSize.paddingMd,
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 30, backgroundColor: Colors.white),
            const SizedBox(width: KSize.defaultSpacingMd),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DefaultText(
                  text: "Username",
                  fontWeight: FontWeight.w600,
                  fontSize: KSize.headingSize,
                ),
                const SizedBox(width: KSize.defaultSpacingSm),
                DefaultText(text: "Phone number", color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

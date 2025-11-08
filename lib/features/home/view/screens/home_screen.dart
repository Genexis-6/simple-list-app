import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/features/home/view/widgets/add_contact_button.dart';
import 'package:list_app/features/home/view/widgets/phone_log_empty.dart';
import 'package:list_app/features/home/viewModel/show_modal_form.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';
import 'package:list_app/utils/constants/text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
            children: [PhoneLogEmpty()]),
        ),
      ),
      floatingActionButton: AddContactButton(operation:()=>ShowModalForm.show(context)),
    );
  }
}

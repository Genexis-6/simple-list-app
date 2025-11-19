import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/features/home/provider/change_app_theme.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:list_app/features/home/view/widgets/add_contact_button.dart';
import 'package:list_app/features/home/view/widgets/add_contact_form.dart';
import 'package:list_app/features/home/view/widgets/contact_tile.dart';
import 'package:list_app/features/home/view/widgets/dismisable_background.dart';
import 'package:list_app/features/home/view/widgets/dismisable_secondary_background.dart';
import 'package:list_app/features/home/view/widgets/edith_contact_form.dart';
import 'package:list_app/features/home/view/widgets/phone_log_empty.dart';
import 'package:list_app/features/home/viewModel/show_modal_form.dart';
import 'package:list_app/utils/constants/sizes.dart';
import 'package:list_app/utils/constants/text.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ContactProvider>().loadFromStorage();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ChangeAppTheme>(
      builder: (context, theme, child) => Scaffold(
        resizeToAvoidBottomInset: true,

        appBar: AppBar(
          centerTitle: true,
          toolbarHeight: KSize.appBarHieght,
          title: DefaultText(
            text: KText.appName,
            fontSize: KSize.appBarTitleSize,
            fontWeight: FontWeight.w700,
          ),
          actions: [
            IconButton(
              onPressed: () => context.read<ChangeAppTheme>().toggleTheme(),
              icon: Icon(
                theme.appThemeState ? Icons.nights_stay : Icons.wb_sunny,
                color: Theme.of(context).colorScheme.primary,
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
            child: Consumer<ContactProvider>(
              builder: (context, contact, _) {
                return contact.allContact.isEmpty
                    ? PhoneLogEmpty()
                    : Column(
                        children: List.generate(contact.allContact.length, (
                          int index,
                        ) {
                          var current = contact.allContact[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: KSize.paddingMd,
                            ),
                            child: Dismissible(
                              key: ValueKey(current.phone),
                              background: DismisableBackground(),
                              secondaryBackground:
                                  DismisableSecondaryBackground(),
                              confirmDismiss:
                                  (DismissDirection direction) async {
                                    if (direction ==
                                        DismissDirection.endToStart) {
                                      return true;
                                    } else {
                                      ShowModalForm.show(
                                        context,
                                        form: EdithContactForm(
                                          contact: current,
                                        ),
                                      );
                                      return false;
                                    }
                                  },
                              onDismissed: (DismissDirection direction) {
                                if (direction == DismissDirection.endToStart) {
                                  contact.removeContact(context, current);
                                }
                              },
                              child: ContactTile(
                                operation: () => ShowModalForm.show(
                                  context,
                                  form: EdithContactForm(contact: current),
                                ),
                                image: current.profilePath,
                                username: current.username,
                                phone: current.phone,
                              ),
                            ),
                          );
                        }),
                      );
              },
            ),
          ),
        ),
        floatingActionButton: AddContactButton(
          operation: () => ShowModalForm.show(context, form: AddContactForm()),
        ),
      ),
    );
  }
}

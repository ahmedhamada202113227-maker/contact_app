import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'one_contact_card_item.dart';

class ContactsItemsList extends StatelessWidget {
  const ContactsItemsList({
    super.key,
    required this.contacts,
    required this.onDeleteContact,
  });

  final List<UserModel> contacts;
  final void Function(int index) onDeleteContact;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Image.asset(
              Assets.assetsImagesHomeRouteMark,
              height: 140,
              width: 140,
            ),
          ),
        ),
        SliverGrid.builder(
          itemCount: contacts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 0.60,
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return OneContactCardItem(
              height: size.height,
              width: size.width,
              userModel: contacts[index],
              onDelete: () => onDeleteContact(index),
            );
          },
        ),
        const SliverToBoxAdapter(child: Gap(100)),
      ],
    );
  }
}

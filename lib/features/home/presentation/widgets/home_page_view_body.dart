import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:flutter/material.dart';

import 'contacts_items_list.dart';
import 'no_contacts_items_list.dart';

class HomePageViewBody extends StatelessWidget {
  const HomePageViewBody({
    super.key,
    required this.contacts,
    required this.onDeleteContact,
  });

  final List<UserModel> contacts;
  final void Function(int index) onDeleteContact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: contacts.isEmpty
          ? const NoContactsItemsList()
          : ContactsItemsList(
              contacts: contacts,
              onDeleteContact: onDeleteContact,
            ),
    );
  }
}

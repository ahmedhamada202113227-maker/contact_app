import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:flutter/material.dart';

import '../widgets/FloatingButtons/floating_buttons.dart';
import '../widgets/home_page_view_body.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key, this.initialContacts = const []});

  final List<UserModel> initialContacts;

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  late final List<UserModel> _contacts;

  @override
  void initState() {
    super.initState();
    _contacts = List<UserModel>.from(widget.initialContacts);
  }

  void _addContact(UserModel contact) {
    setState(() {
      _contacts.add(contact);
    });
  }

  void _deleteContactByIndex(int index) {
    if (index < 0 || index >= _contacts.length) return;
    setState(() {
      _contacts.removeAt(index);
    });
  }

  void _deleteLastContact() {
    if (_contacts.isEmpty) return;
    setState(() {
      _contacts.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        bottom: false,
        child: HomePageViewBody(
          contacts: _contacts,
          onDeleteContact: _deleteContactByIndex,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingButtons(
        isExistContacts: _contacts.isNotEmpty,
        onAddContact: _addContact,
        onDeleteLastContact: _deleteLastContact,
      ),
    );
  }
}

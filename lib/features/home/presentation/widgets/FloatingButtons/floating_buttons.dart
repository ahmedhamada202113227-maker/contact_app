import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:contact_app/features/home/presentation/widgets/FloatingButtons/bottom_sheet_body.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FloatingButtons extends StatelessWidget {
  const FloatingButtons({
    super.key,
    required this.isExistContacts,
    required this.onAddContact,
    required this.onDeleteLastContact,
  });

  final bool isExistContacts;
  final void Function(UserModel contact) onAddContact;
  final VoidCallback onDeleteLastContact;

  void _modalBottomSheetMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.darkBlue,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.0),
                topRight: Radius.circular(25.0),
              ),
            ),
            child: BottomSheetBody(
              onAddContact: (contact) {
                onAddContact(contact);
                Navigator.of(sheetContext).pop();
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        if (isExistContacts)
          FloatingActionButton(
            heroTag: 'delete_contact_fab',
            onPressed: onDeleteLastContact,
            backgroundColor: AppColors.red,
            child: SvgPicture.asset(Assets.assetsImagesHomeBin),
          ),
        FloatingActionButton(
          heroTag: 'add_contact_fab',
          onPressed: () {
            _modalBottomSheetMenu(context);
          },
          backgroundColor: AppColors.lightBej,
          child: SvgPicture.asset(Assets.assetsImagesHomeAdd),
        ),
      ],
    );
  }
}

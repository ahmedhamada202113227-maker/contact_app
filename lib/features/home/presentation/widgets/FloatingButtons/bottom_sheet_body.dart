import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:contact_app/shared/custom_text_from_field.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BottomSheetBody extends StatefulWidget {
  const BottomSheetBody({super.key, required this.onAddContact});

  final void Function(UserModel contact) onAddContact;

  @override
  State<BottomSheetBody> createState() => _BottomSheetBodyState();
}

class _BottomSheetBodyState extends State<BottomSheetBody> {
  static const List<String> _profileImages = [
    Assets.assetsImagesProfileProfile1,
    Assets.assetsImagesProfileProfile2,
    Assets.assetsImagesProfileProfile3,
    Assets.assetsImagesProfileProfile4,
  ];

  final TextEditingController _userName = TextEditingController();
  final TextEditingController _userEmail = TextEditingController();
  final TextEditingController _userPhone = TextEditingController();

  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  String? _userNamePreview;
  String? _userEmailPreview;
  String? _userNumberPreview;
  int? _selectedImageIndex;

  @override
  void dispose() {
    _userName.dispose();
    _userEmail.dispose();
    _userPhone.dispose();
    super.dispose();
  }

  void _cycleProfileImage() {
    setState(() {
      if (_selectedImageIndex == null) {
        _selectedImageIndex = 0;
      } else {
        _selectedImageIndex = (_selectedImageIndex! + 1) % _profileImages.length;
      }
    });
  }

  void _submit() {
    if (!_globalKey.currentState!.validate()) return;
    final selectedImage = _profileImages[_selectedImageIndex ?? 0];
    widget.onAddContact(
      UserModel(
        userName: _userName.text.trim(),
        userEmail: _userEmail.text.trim(),
        userPhone: _userPhone.text.trim(),
        userImg: selectedImage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final previewImage = _selectedImageIndex == null
        ? Assets.assetsImagesHomeImageNotPreview
        : _profileImages[_selectedImageIndex!];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GestureDetector(
                      onTap: _cycleProfileImage,
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.lightBej,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(previewImage, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Text(
                        (_userNamePreview?.trim().isNotEmpty ?? false)
                            ? _userNamePreview!
                            : 'User Name',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.medium16,
                      ),
                      const Divider(
                        color: AppColors.lightBej,
                        height: 10,
                        endIndent: 20,
                        thickness: 2,
                      ),
                      Text(
                        (_userEmailPreview?.trim().isNotEmpty ?? false)
                            ? _userEmailPreview!
                            : 'example@email.com',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.medium16,
                      ),
                      const Divider(
                        color: AppColors.lightBej,
                        height: 10,
                        endIndent: 20,
                        thickness: 2,
                      ),
                      Text(
                        (_userNumberPreview?.trim().isNotEmpty ?? false)
                            ? _userNumberPreview!
                            : '+200000000000',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.medium16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Form(
              key: _globalKey,
              child: Column(
                children: [
                  CustomTextFromField(
                    hintTxt: 'Enter User Name',
                    keyboardType: TextInputType.name,
                    controller: _userName,
                    autofocus: true,
                    onChanged: (val) {
                      setState(() {
                        _userNamePreview = val;
                      });
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'User Name Is Empty, Please Enter User Name';
                      }
                      return null;
                    },
                  ),
                  CustomTextFromField(
                    hintTxt: 'Enter User Email',
                    keyboardType: TextInputType.emailAddress,
                    controller: _userEmail,
                    onChanged: (val) {
                      setState(() {
                        _userEmailPreview = val;
                      });
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'User Email Is Empty, Please Enter User Email';
                      }
                      return null;
                    },
                  ),
                  CustomTextFromField(
                    hintTxt: 'Enter User Phone',
                    keyboardType: TextInputType.phone,
                    controller: _userPhone,
                    onChanged: (val) {
                      setState(() {
                        _userNumberPreview = val;
                      });
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'User Phone Is Empty, Please Enter User Phone';
                      }
                      return null;
                    },
                  ),
                  const Gap(8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: TextButton(
                        onPressed: _submit,
                        style: ButtonStyle(
                          backgroundColor: const WidgetStatePropertyAll(
                            AppColors.lightBej,
                          ),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        child: Text(
                          'Enter user',
                          style: AppStyles.light20.copyWith(
                            color: AppColors.darkBlue,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

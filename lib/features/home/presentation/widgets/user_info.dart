import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({
    super.key,
    required this.width,
    required this.height,
    required this.userModel,
    required this.onDelete,
  });

  final double width;
  final double height;
  final UserModel userModel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 4,
          children: [
            Image.asset(
              Assets.assetsImagesHomeExclude,
              height: 18,
              width: 18,
            ),
            Expanded(
              child: Text(
                userModel.userEmail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.semiBold16.copyWith(
                  fontSize: 10,
                  color: AppColors.darkBlue,
                ),
              ),
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 4,
          children: [
            Image.asset(
              Assets.assetsImagesHomePhoneCall,
              height: 18,
              width: 18,
            ),
            Expanded(
              child: Text(
                userModel.userPhone,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.semiBold16.copyWith(
                  fontSize: 10,
                  color: AppColors.darkBlue,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          height: 32,
          child: TextButton(
            onPressed: onDelete,
            style: ButtonStyle(
              backgroundColor: const WidgetStatePropertyAll(AppColors.red),
              padding: const WidgetStatePropertyAll(EdgeInsets.zero),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                SvgPicture.asset(
                  Assets.assetsImagesHomeBin,
                  height: 15,
                  width: 15,
                ),
                Text(
                  'Delete',
                  style: AppStyles.light16.copyWith(
                    color: AppColors.white,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

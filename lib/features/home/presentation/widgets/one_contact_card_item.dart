import 'package:contact_app/features/home/data/models/user_model.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

import 'user_info.dart';

class OneContactCardItem extends StatelessWidget {
  const OneContactCardItem({
    super.key,
    required this.height,
    required this.width,
    required this.userModel,
    required this.onDelete,
  });

  final double height;
  final double width;
  final UserModel userModel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightBej,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(userModel.userImg, fit: BoxFit.cover),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 110),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightBej,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      userModel.userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.medium16.copyWith(
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: UserInfo(
              width: width,
              height: height,
              userModel: userModel,
              onDelete: onDelete,
            ),
          ),
        ],
      ),
    );
  }
}

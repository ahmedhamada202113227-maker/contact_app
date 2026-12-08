import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class NoContactsItemsList extends StatelessWidget {
  const NoContactsItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Image.asset(
            Assets.assetsImagesHomeRouteMark,
            height: 140,
            width: 140,
          ),
        ),
        const Spacer(),
        Flexible(
          flex: 4,
          child: Image.asset(
            Assets.assetsImagesHomeListEmpty,
            fit: BoxFit.contain,
          ),
        ),
        const Gap(16),
        const Text(
          'There is No Contacts Added Here',
          style: AppStyles.medium20,
          textAlign: TextAlign.center,
        ),
        const Spacer(flex: 2),
      ],
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:services_app/utils/resources.dart';

class PickedImageTile extends StatelessWidget {
  final File file;
  final Function() deleteFile;
  const PickedImageTile({
    super.key,
    required this.file,
    required this.deleteFile,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.file(
        file,
        width: 86 * ratio,
        height: 51 * ratio,
      ),
      title: Text(
        file.path.split('/').last,
        style: Fonts().s14w400(ratio),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check,
            color: AppColors.activeColor,
          ),
          Gap(10 * ratio),
          InkWell(
            onTap: deleteFile,
            child: Container(
              height: 24 * ratio,
              width: 24 * ratio,
              decoration: BoxDecoration(
                color: AppColors.inactiveColor.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

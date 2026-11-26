import 'package:material_ui/material_ui.dart';
import 'package:cash_money/core/constants/app_colors.dart';


class LoadingWidget {
  static const _spacing = 24.0;
  static const sizedBox = SizedBox(
    height: _spacing,
    width: _spacing,
    child: CircularProgressIndicator(
      color: AppColors.black,
      strokeWidth: 3,
    ),
  );
}
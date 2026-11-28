import 'icon_button_widget.dart';
import '../../constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';


class AppBarWidget {
  static PreferredSizeWidget build() {
    return AppBar(
        leading: const IconButtonWidget(),
        backgroundColor: AppColors.transparent
    );
  }
}

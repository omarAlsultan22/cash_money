import 'package:material_ui/material_ui.dart';
import 'package:cash_money/core/constants/app_durations.dart';


class NavigatorWithDelay {
  static void build({
    required Widget link,
    required BuildContext context,
  }) {
    Future.delayed(const Duration(seconds: AppDurations.oneSecond), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => link
        ),
      );
    });
  }
}
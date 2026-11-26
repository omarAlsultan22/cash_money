import '../enums/questions_keys.dart';
import 'package:cupertino_ui/cupertino_ui.dart';


mixin ListenerMixin<T extends StatefulWidget> on State<T> {
  late QuestionsKeys key;

  void initializeListener(QuestionsKeys screenKey) {
    key = screenKey;
  }

  bool handleListener(QuestionsKeys? screenKey) {
    return key == screenKey;
  }
}
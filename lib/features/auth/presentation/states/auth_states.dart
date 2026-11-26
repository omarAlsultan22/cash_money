import 'package:cash_money/core/data/models/message_result.dart';


class AuthState {
  final MessageResult? messageResult;

  const AuthState({this.messageResult});

  factory AuthState.initial(){
    return const AuthState(messageResult: MessageResult());
  }
}
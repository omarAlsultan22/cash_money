import 'package:cash_money/features/auth/presentation/cubits/sign_in_cubit.dart';
import 'package:cash_money/core/services/session_service.dart';
import '../../../../core/di/service _locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/layouts/sign_in_layout.dart';
import 'package:material_ui/material_ui.dart';
import '../states/auth_states.dart';


class SignInScreen extends StatelessWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SignInCubit>(
      create: (context) =>
          sl<SignInCubit>(),
      child: BlocBuilder<SignInCubit, AuthState>(
          builder: (context, state) {
            final cubit = SignInCubit.get(context);
            return SignInLayout(
                sessionService: sl<SessionService>(),
                messageResult: state.messageResult!,
                signIn: ({
                  required String userEmail,
                  required String userPassword
                }) async =>
                await cubit.signIn(
                    userEmail: userEmail, userPassword: userPassword
                )
            );
          }
      ),
    );
  }
}

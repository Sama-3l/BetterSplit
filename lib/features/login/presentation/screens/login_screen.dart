import 'package:bettersplitapp/core/utils/common/buttons/primary_button.dart';
import 'package:bettersplitapp/core/utils/common/textfield.dart';
import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:bettersplitapp/features/login/presentation/blocs/cubits/LoginCubit/login_cubit.dart';
import 'package:bettersplitapp/features/top_bar_widget/screens/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final controller = TextEditingController();

  void clear() {
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    return Scaffold(
      backgroundColor: ColorsConstants.backgroundBlack, // theme.backgroundBlack
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TopBar
          TopBar(
            title: "Login",
            subtitle: "Hello!",
            onTap: () {},
            topPadding: 72,
          ),
          Container(
            decoration: BoxDecoration(
              color: ColorsConstants.accentGreen,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16,
              ).copyWith(bottom: 16),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      secondary: true,
                      title: "Cancel",
                      onTap: () => clear(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: PrimaryButton(
                      title: "Apply",
                      onTap: () =>
                          cubit.checkExistingUser(context, controller.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32.0),
            child: InputField(
              textInputType: TextInputType.number,
              controller: controller,
              hintText: "1234-5678-90",
              maxLength: 10,
              title: 'Phone Number',
              subtitle: "(Don't include country code)",
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:bettersplitapp/core/utils/common/buttons/primary_button.dart';
import 'package:bettersplitapp/core/utils/common/textfield.dart';
import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:bettersplitapp/features/home/domain/entities/user.dart';
import 'package:bettersplitapp/features/main_app/presentation/blocs/cubits/MainAppCubit/main_app_cubit.dart';
import 'package:bettersplitapp/features/top_bar_widget/screens/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key, required this.currUser});

  final UserEntity currUser;

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final upiIDController = TextEditingController();

  String? changed(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : text;
  }

  @override
  void initState() {
    super.initState();
    nameController.addListener(() => setState(() {}));
    usernameController.addListener(() => setState(() {}));
    upiIDController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    upiIDController.dispose();
    super.dispose();
  }

  void clear() {
    nameController.clear();
    usernameController.clear();
    upiIDController.clear();
  }

  Widget _infoTab(String title, String info) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyles.fustatExtraBold.copyWith(
            fontSize: 12,
            letterSpacing: -0.8,
          ),
        ),
        Text(
          info,
          style: TextStyles.fustatBold.copyWith(
            fontSize: 10,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsConstants.backgroundBlack,
      body: Column(
        children: [
          TopBar(
            title: "Edit Profile",
            onTap: () {},
            topPadding: 72,
            backButton: true,
          ),
          Container(
            color: ColorsConstants.accentGreen,
            padding: EdgeInsets.all(16),
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ColorsConstants.surfaceGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _infoTab(
                    "Username",
                    usernameController.text.isEmpty
                        ? widget.currUser.upiID
                        : usernameController.text,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: _infoTab(
                      "Name",
                      nameController.text.isEmpty
                          ? widget.currUser.name
                          : nameController.text,
                    ),
                  ),
                  _infoTab(
                    "UpI ID",
                    upiIDController.text.isEmpty
                        ? widget.currUser.number
                        : upiIDController.text,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Action buttons (Cancel, Apply)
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
                              onTap: () {
                                context.read<MainAppCubit>().updateUser(
                                  widget.currUser.copyWith(
                                    name: changed(nameController),
                                    userName: changed(usernameController),
                                    upiID: changed(upiIDController),
                                  ),
                                );
                                GoRouter.of(context).pop();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Input fields
                  InputField(
                    controller: usernameController,
                    hintText: widget.currUser.userName,
                    title: 'Username',
                  ),
                  const SizedBox(height: 16),
                  InputField(
                    controller: nameController,
                    hintText: widget.currUser.name,
                    title: 'Name',
                  ),
                  const SizedBox(height: 16),
                  InputField(
                    controller: upiIDController,
                    textCapitalization: TextCapitalization.none,
                    hintText: widget.currUser.upiID,
                    title: 'UPI ID',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

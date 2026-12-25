import 'package:bettersplitapp/core/usecase/usecase.dart';
import 'package:bettersplitapp/core/utils/constants/extensions.dart';
import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:bettersplitapp/features/friends/data/usecases/delete_all_users_usecase.dart';
import 'package:bettersplitapp/features/friends/data/usecases/get_all_users_usecase.dart';
import 'package:bettersplitapp/features/home/data/usecases/get_user_by_number_usecase.dart';
import 'package:bettersplitapp/features/login/data/usecases/save_user_usecase.dart';
import 'package:bettersplitapp/features/home/domain/entities/user.dart';
import 'package:bettersplitapp/features/main_app/presentation/blocs/cubits/MainAppCubit/main_app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final SaveUserUseCase saveUserUseCase;
  final GetAllUsersUsecase getAllUsersUsecases;
  final DeleteAllUsersUsecase deleteAllUsersUsecase;
  final GetUserByNumberUsecase getUserByNumberUsecase;
  LoginCubit(
    this.saveUserUseCase,
    this.getAllUsersUsecases,
    this.deleteAllUsersUsecase,
    this.getUserByNumberUsecase,
  ) : super(LoginInitial());

  Future<void> checkExistingUser(
    BuildContext context,
    String phoneNumber,
  ) async {
    if (phoneNumber.length == 10) {
      final result = await getUserByNumberUsecase(phoneNumber);

      result.fold(
        (_) {
          context.read<MainAppCubit>().onboardingToggle(true, phoneNumber);
        },
        (result) {
          if (result != null) {
            context.read<MainAppCubit>().updateUser(result);
          } else {
            context.read<MainAppCubit>().onboardingToggle(true, phoneNumber);
          }
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorsConstants.onSurfaceBlack,
          behavior: SnackBarBehavior.floating,
          padding: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: IntrinsicHeight(
            child: Row(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    alignment: Alignment.center,

                    decoration: BoxDecoration(
                      color: ColorsConstants.surfaceBlack,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      Icons.info_rounded,
                      size: 20,
                      color: ColorsConstants.warningRed,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Alert:",
                      style: TextStyles.fustatExtraBold.copyWith(
                        color: ColorsConstants.warningRed,
                        letterSpacing: -0.8,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "Phone Number Required",
                      style: TextStyles.fustatSemiBold.copyWith(
                        color: ColorsConstants.warningRed.withValues(
                          alpha: 0.4,
                        ),
                        letterSpacing: -0.5,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                InkWell(
                  onTap: () => ScaffoldMessenger.of(context).clearSnackBars(),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: ColorsConstants.defaultWhite.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  /// This is where you’d call your use case to persist the user
  Future<void> saveUser(BuildContext context, String phoneNumber) async {
    UserEntity user;
    if (state.nameController.text.isNotEmpty ||
        state.usernameController.text.isNotEmpty ||
        state.nameController.text.length > 10 ||
        state.upiIDController.text.isNotEmpty) {
      user = UserEntity(
        id: Uuid().v4(),
        name: state.nameController.text,
        userName: state.usernameController.text.toCapitalized,
        number: phoneNumber,
        upiID: state.upiIDController.text,
        currentUser: true,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorsConstants.onSurfaceBlack,
          behavior: SnackBarBehavior.floating,
          padding: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: IntrinsicHeight(
            child: Row(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    alignment: Alignment.center,

                    decoration: BoxDecoration(
                      color: ColorsConstants.surfaceBlack,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      Icons.info_rounded,
                      size: 20,
                      color: ColorsConstants.warningRed,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Alert:",
                      style: TextStyles.fustatExtraBold.copyWith(
                        color: ColorsConstants.warningRed,
                        letterSpacing: -0.8,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "All fields are required",
                      style: TextStyles.fustatSemiBold.copyWith(
                        color: ColorsConstants.warningRed.withValues(
                          alpha: 0.4,
                        ),
                        letterSpacing: -0.5,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                InkWell(
                  onTap: () => ScaffoldMessenger.of(context).clearSnackBars(),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: ColorsConstants.defaultWhite.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      return;
    }

    final result = await saveUserUseCase(user);
    result.fold((failure) {}, (_) {
      clear();
      context.read<MainAppCubit>().loadCurrentUser();
    });
  }

  Future<List<UserEntity>> getAllUsers() async {
    final users = await getAllUsersUsecases(NoParams());
    users.fold((fail) {}, (users) => users);
    return [];
  }

  Future<void> deleteAllUsers() async {
    await deleteAllUsersUsecase(NoParams());
    getAllUsers();
  }

  void clear() {
    state.nameController.clear();
    state.usernameController.clear();
    state.upiIDController.clear();

    emit(LoginInitial());
  }
}

import 'package:bettersplitapp/core/utils/common/buttons/circular_button.dart';
import 'package:bettersplitapp/core/utils/common/textfield.dart';
import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:bettersplitapp/features/home/domain/models/local/user_model_local.dart';
import 'package:bettersplitapp/features/trip_screen/presentation/blocs/cubits/AddContactCubit/add_contact_cubit.dart';
import 'package:bettersplitapp/features/trip_screen/presentation/widgets/add_contact_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

class AddContactsScreen extends StatelessWidget {
  AddContactsScreen({super.key, required this.initialUsers});

  late final Future<List<Contact>> _contacts = FlutterContacts.getContacts(
    withProperties: true,
  );
  final List<Map<String, dynamic>> initialUsers;
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final focusNotifier = ValueNotifier<bool>(focusNode.hasFocus);

    focusNode.addListener(() {
      focusNotifier.value = focusNode.hasFocus;
    });
    final numbersIncluded = initialUsers.map((e) => e["number"]);
    return FractionallySizedBox(
      heightFactor: 0.75,
      child: Container(
        decoration: BoxDecoration(
          color: ColorsConstants.backgroundBlack,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          children: [
            /// NEEDS AN ALREADY ADDED FRIENDS LIST -> GetAllUsersUseCase
            /// AND A SEARCH BAR THAT FINDS USERS AND FILTERS IN BOTH LISTS
            Expanded(
              child: FutureBuilder(
                future: _contacts,
                builder: (context, snapshot) {
                  final contacts = snapshot.data ?? [];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: ColorsConstants.accentGreen,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                          ),
                          child: Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CircularButton(
                                  icon: CupertinoIcons.arrow_left,
                                  backgroundColor: CupertinoColors.transparent,
                                  onTap: () =>
                                      GoRouter.of(context).pop(<UserModel>[]),
                                  color: ColorsConstants.backgroundBlack,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                'Add Friends',
                                style: TextStyles.fustatBold.copyWith(
                                  fontSize: 24,
                                  letterSpacing: -0.8,
                                ),
                              ),
                              const Spacer(),
                              CircularButton(
                                icon: CupertinoIcons.check_mark,
                                backgroundColor: CupertinoColors.transparent,
                                onTap: () {},
                                color: ColorsConstants.backgroundBlack
                                    .withValues(alpha: 0.2),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: SizedBox.square(
                              dimension: 24,
                              child: CircularProgressIndicator.adaptive(
                                valueColor: const AlwaysStoppedAnimation(
                                  ColorsConstants.backgroundBlack,
                                ),
                                backgroundColor: ColorsConstants.accentGreen,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return BlocProvider(
                    create: (context) => AddContactsCubit(
                      contacts: contacts,
                      initialUsers: initialUsers,
                    ),
                    child: BlocBuilder<AddContactsCubit, AddContactsState>(
                      builder: (context, state) {
                        final thisContacts = state.contacts;
                        final cubit = context.read<AddContactsCubit>();
                        return Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: ColorsConstants.accentGreen,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(32),
                                  topRight: Radius.circular(32),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: CircularButton(
                                      icon: CupertinoIcons.arrow_left,
                                      backgroundColor:
                                          CupertinoColors.transparent,
                                      onTap: () => GoRouter.of(
                                        context,
                                      ).pop(<UserModel>[]),
                                      color: ColorsConstants.backgroundBlack,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    'Add Friends',
                                    style: TextStyles.fustatBold.copyWith(
                                      fontSize: 24,
                                      letterSpacing: -0.8,
                                    ),
                                  ),
                                  const Spacer(),
                                  CircularButton(
                                    icon: CupertinoIcons.check_mark,
                                    backgroundColor:
                                        CupertinoColors.transparent,
                                    onTap: () {
                                      GoRouter.of(context).pop(
                                        state.contacts
                                            .where((e) => e.selected)
                                            .map((e) {
                                              String number = "";
                                              for (var num
                                                  in e
                                                      .contact
                                                      .phones[e.phoneIndex]
                                                      .number
                                                      .characters) {
                                                if ((num.codeUnitAt(0) >=
                                                            "0".codeUnitAt(0) &&
                                                        num.codeUnitAt(0) <=
                                                            "9".codeUnitAt(
                                                              0,
                                                            )) ||
                                                    num.codeUnitAt(0) ==
                                                        "+".codeUnitAt(0)) {
                                                  number += num;
                                                }
                                              }
                                              return UserModel(
                                                id: Uuid().v4(),
                                                name: e.contact.displayName,
                                                userName: e.contact.displayName
                                                    .split(' ')[0],
                                                number: number,
                                                upiID: "",
                                              );
                                            })
                                            .toList(),
                                      );
                                    },
                                    color: ColorsConstants.backgroundBlack,
                                  ),
                                ],
                              ),
                            ),
                            ValueListenableBuilder(
                              valueListenable: focusNotifier,
                              builder: (context, value, child) {
                                return Padding(
                                  padding: const EdgeInsets.all(
                                    16.0,
                                  ).copyWith(bottom: 24),
                                  child: InputField(
                                    padding: EdgeInsets.zero,
                                    focusNode: focusNode,
                                    prefixIcon: Align(
                                      alignment: Alignment(0.5, 0),
                                      child: Icon(
                                        CupertinoIcons.search,
                                        size: 12,
                                        color: value
                                            ? ColorsConstants.defaultWhite
                                            : ColorsConstants.defaultWhite
                                                  .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    onChanged: (value) =>
                                        cubit.searchContacts(value),
                                    controller: controller,
                                  ),
                                );
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: AddContactTile(
                                user: contacts[0],
                                selected: state.allSelected,
                                /* handle state.allSelected if you have */
                                onUpdateSelectedNumber: (value) {},
                                onSelected: (value) => cubit.allSelected(),
                                indexZero: true,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: ListView.separated(
                                  itemCount: thisContacts.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    final contactKey = ValueKey(
                                      thisContacts[index].contact.id,
                                    );
                                    final isPresent = numbersIncluded.contains(
                                      thisContacts[index].contact.phones,
                                    );
                                    return AddContactTile(
                                      key: contactKey,
                                      user: thisContacts[index].contact,
                                      selected: isPresent
                                          ? isPresent
                                          : thisContacts[index].selected,
                                      onUpdateSelectedNumber: (value) =>
                                          cubit.updateNumber(
                                            index - 1,
                                            thisContacts[index]
                                                .contact // contact
                                                .phones
                                                .indexWhere(
                                                  (e) => e.number == value,
                                                ),
                                          ),
                                      onSelected: (value) =>
                                          cubit.toggleSelected(
                                            index,
                                            value,
                                            controller,
                                          ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

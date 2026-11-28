// ignore_for_file: must_be_immutable

part of 'add_contact_cubit.dart';

@immutable
sealed class AddContactsState {
  final List<AddContactEntity> allContacts;
  final List<AddContactEntity> contacts;

  final int selectedIndex;
  final bool allSelected;

  const AddContactsState({
    required this.allContacts,
    required this.contacts,
    this.allSelected = false,
    this.selectedIndex = 0,
  });

  AddContactsState copyWith({
    List<AddContactEntity>? allContacts,
    List<AddContactEntity>? contacts,
    int? selectedIndex,
    bool? allSelected,
  }) {
    return AddContactsUpdate(
      allContacts: allContacts ?? this.allContacts,
      contacts: contacts ?? this.contacts,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      allSelected: allSelected ?? this.allSelected,
    );
  }
}

final class AddContactsUpdate extends AddContactsState {
  const AddContactsUpdate({
    required super.allContacts,
    required super.contacts,
    super.allSelected,
    super.selectedIndex,
  });
}

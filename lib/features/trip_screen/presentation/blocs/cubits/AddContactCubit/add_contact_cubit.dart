import 'package:bettersplitapp/features/trip_screen/domain/entities/add_contact_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/contact.dart';

part 'add_contact_state.dart';

class AddContactsCubit extends Cubit<AddContactsState> {
  final List<Contact> contacts;
  final List<Map<String, dynamic>>? initialUsers;

  AddContactsCubit({required this.contacts, this.initialUsers})
    : super(
        _initialState(
          contacts,
          initialUsers?.map<String>((e) => e['number']).toList() ?? [],
        ),
      );

  static String _normalizePhoneNumber(String number) {
    return number.replaceAll(RegExp(r'[\s\-()+.]'), '');
  }

  static AddContactsState _initialState(
    List<Contact> contacts,
    List<String> preselectedNumbers,
  ) {
    final normalizedNumbers = preselectedNumbers
        .map(_normalizePhoneNumber)
        .toSet();

    final entities = contacts.indexed.map((e) {
      final contact = e.$2;

      // Check whether any phone number belonging to this contact
      // matches the preselected numbers.
      final isSelected = contact.phones.any(
        (phone) =>
            normalizedNumbers.contains(_normalizePhoneNumber(phone.number)),
      );

      return AddContactEntity(
        contact: contact,
        phoneIndex: 0,
        selected: isSelected,
        originalIndex: e.$1,
      );
    }).toList();

    final allSelected =
        entities.isNotEmpty && entities.every((e) => e.selected);

    entities.sort((a, b) {
      if (a.selected != b.selected) {
        return a.selected ? -1 : 1;
      }
      return a.originalIndex.compareTo(b.originalIndex);
    });

    return AddContactsUpdate(
      allContacts: entities
        ..sort((a, b) => a.originalIndex.compareTo(b.originalIndex)),
      contacts: entities,
      allSelected: allSelected,
    );
  }

  List<AddContactEntity> _sortContacts(List<AddContactEntity> contacts) {
    final sorted = List<AddContactEntity>.from(contacts);

    sorted.sort((a, b) {
      if (a.selected != b.selected) {
        return a.selected ? -1 : 1;
      }

      return a.originalIndex.compareTo(b.originalIndex);
    });

    return sorted;
  }

  void updateNumber(int index, int phoneIndex) {
    final entity = state.contacts[index];

    entity.updatePhoneNumber(phoneIndex);

    _emitUpdatedState();
  }

  void toggleSelected(
    int index,
    bool selected,
    TextEditingController controller,
  ) {
    final entity = state.contacts[index];

    entity.selected = selected;
    controller.clear();
    resetFilter();
    _emitUpdatedState();
  }

  void searchContacts(String query) {
    final lowerQuery = query.trim().toLowerCase();

    if (lowerQuery.isEmpty) {
      resetFilter();
      return;
    }

    final filtered = state.allContacts.where((entity) {
      final name = entity.contact.displayName.toLowerCase();

      final phones = entity.contact.phones
          .map((p) => p.number)
          .join(' ')
          .toLowerCase();

      return name.contains(lowerQuery) || phones.contains(lowerQuery);
    }).toList();

    emit(state.copyWith(contacts: _sortContacts(filtered)));
  }

  void resetFilter() {
    emit(state.copyWith(contacts: _sortContacts(state.allContacts)));
  }

  void allSelected() {
    final newValue = !state.allSelected;

    for (final contact in state.allContacts) {
      contact.selected = newValue;
    }

    emit(
      state.copyWith(
        allSelected: newValue,
        allContacts: List.from(state.allContacts),
        contacts: _sortContacts(state.contacts),
      ),
    );
  }

  void _emitUpdatedState() {
    final isAllSelected =
        state.allContacts.isNotEmpty &&
        state.allContacts.every((contact) => contact.selected);

    emit(
      state.copyWith(
        allSelected: isAllSelected,
        allContacts: List.from(state.allContacts),
        contacts: _sortContacts(state.contacts),
      ),
    );
  }

  List<AddContactEntity> get selectedContacts {
    return state.allContacts.where((contact) => contact.selected).toList();
  }
}

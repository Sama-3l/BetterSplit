import 'package:flutter_contacts/flutter_contacts.dart';

class AddContactEntity {
  final Contact contact;
  int phoneIndex;
  bool selected;
  int originalIndex;

  AddContactEntity({
    required this.contact,
    required this.phoneIndex,
    required this.selected,
    required this.originalIndex,
  });

  void toggleSelected() {
    selected = !selected;
  }

  void updatePhoneNumber(int index) {
    phoneIndex = index;
  }
}

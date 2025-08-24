abstract class ContactsEvent {}

class GetContacts extends ContactsEvent {}

class AddContact extends ContactsEvent {
  final String email;

  AddContact(this.email);
}

class CheckOrCreateConversation extends ContactsEvent {
  final String contactId;
  final String contactName;

  CheckOrCreateConversation(this.contactId, this.contactName);
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swifttalk_frontend/features/contacts/domain/usecases/add_contact_use_case.dart';
import 'package:swifttalk_frontend/features/contacts/domain/usecases/get_contacts_use_case.dart';
import 'package:swifttalk_frontend/features/contacts/presentation/bloc/contacts_event.dart';
import 'package:swifttalk_frontend/features/contacts/presentation/bloc/contacts_state.dart';
import 'package:swifttalk_frontend/features/conversation/domain/usecases/check_or_create_conversations_use_case.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final GetContactsUseCase getContactsUseCase;
  final AddContactUseCase addContactUseCase;
  final CheckOrCreateConversationsUseCase checkOrCreateConversationsUseCase;

  ContactsBloc(
    this.getContactsUseCase,
    this.addContactUseCase,
    this.checkOrCreateConversationsUseCase,
  ) : super(ContactsInitial()) {
    on<GetContacts>(_onGetContacts);
    on<AddContact>(_onAddContact);
    on<CheckOrCreateConversation>(_onCheckOrCreateConversation);
  }

  Future<void> _onGetContacts(
    GetContacts event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    try {
      final contacts = await getContactsUseCase();
      emit(ContactsLoaded(contacts));
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }

  void _onAddContact(AddContact event, Emitter<ContactsState> emit) async {
    emit(ContactsLoading());
    try {
      await addContactUseCase(email: event.email);
      emit(ContactAdded());
      add(GetContacts());
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }

  void _onCheckOrCreateConversation(
    CheckOrCreateConversation event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    try {
      final conversationId = await checkOrCreateConversationsUseCase(
        contactId: event.contactId,
      );
      emit(
        ConversationReady(
          conversationId: conversationId,
          contactName: event.contactName,
        ),
      );
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }
}

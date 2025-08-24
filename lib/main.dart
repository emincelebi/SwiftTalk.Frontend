import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:swifttalk_frontend/core/socket_service.dart';
import 'package:swifttalk_frontend/core/theme.dart';
import 'package:swifttalk_frontend/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:swifttalk_frontend/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:swifttalk_frontend/features/auth/domain/usecases/login_use_case.dart';
import 'package:swifttalk_frontend/features/auth/domain/usecases/register_use_case.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swifttalk_frontend/features/auth/presentation/pages/auth_page.dart';
import 'package:swifttalk_frontend/features/contacts/data/datasources/contacts_remote_data_sources.dart';
import 'package:swifttalk_frontend/features/contacts/data/repositories/contact_repository_impl.dart';
import 'package:swifttalk_frontend/features/contacts/domain/usecases/add_contact_use_case.dart';
import 'package:swifttalk_frontend/features/contacts/domain/usecases/get_contacts_use_case.dart';
import 'package:swifttalk_frontend/features/contacts/presentation/bloc/contacts_bloc.dart';
import 'package:swifttalk_frontend/features/conversation/data/datasources/conversations_remote_data_source.dart';
import 'package:swifttalk_frontend/features/conversation/data/repositories/conversations_repository_impl.dart';
import 'package:swifttalk_frontend/features/conversation/domain/usecases/check_or_create_conversations_use_case.dart';
import 'package:swifttalk_frontend/features/conversation/domain/usecases/fetch_conversation_use_case.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_bloc.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/pages/conversations_page.dart';
import 'package:swifttalk_frontend/features/messages/data/datasources/message_remote_data_source.dart';
import 'package:swifttalk_frontend/features/messages/data/repositories/messages_repository_impl.dart';
import 'package:swifttalk_frontend/features/messages/domain/usecases/fetch_messages_use_case.dart';
import 'package:swifttalk_frontend/features/messages/presentation/bloc/message_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  final SocketService socketService = SocketService();
  await socketService.initializeSocket();
  final authRepository = AuthRepositoryImpl(
    authremoteDataSource: AuthRemoteDataSource(),
  );
  final conversationRepository = ConversationsRepositoryImpl(
    conversationsRemoteDataSource: ConversationsRemoteDataSource(),
  );
  final messagesRepository = MessagesRepositoryImpl(
    messageRemoteDataSource: MessageRemoteDataSource(),
  );
  final contactsRepository = ContactRepositoryImpl(
    remoteDataSources: ContactsRemoteDataSources(),
  );
  runApp(
    MyApp(
      authRepository: authRepository,
      conversationsRepository: conversationRepository,
      messagesRepository: messagesRepository,
      contactsRepository: contactsRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepositoryImpl authRepository;
  final ConversationsRepositoryImpl conversationsRepository;
  final MessagesRepositoryImpl messagesRepository;
  final ContactRepositoryImpl contactsRepository;
  const MyApp({
    super.key,
    required this.authRepository,
    required this.conversationsRepository,
    required this.messagesRepository,
    required this.contactsRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(
            registerUseCase: RegisterUseCase(authRepository: authRepository),
            loginUseCase: LoginUseCase(authRepository: authRepository),
          ),
        ),
        BlocProvider(
          create: (_) => ConversationsBloc(
            fetchConversationsUseCase: FetchConversationUseCase(
              conversationRepository: conversationsRepository,
            ),
          ),
        ),
        BlocProvider(
          create: (_) => MessageBloc(
            fetchMessagesUseCase: FetchMessagesUseCase(
              repository: messagesRepository,
            ),
          ),
        ),
        BlocProvider(
          create: (_) => ContactsBloc(
            GetContactsUseCase(repository: contactsRepository),
            AddContactUseCase(repository: contactsRepository),
            CheckOrCreateConversationsUseCase(
              repository: conversationsRepository,
            ),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: AppTheme.darkTheme,
        home: const AuthPage(),
        routes: {
          '/auth': (_) => const AuthPage(),
          '/conversationPage': (_) => const ConversationsPage(),
        },
      ),
    );
  }
}

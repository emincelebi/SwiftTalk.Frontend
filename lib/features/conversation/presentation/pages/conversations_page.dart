import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:swifttalk_frontend/core/constants/color_constants.dart';
import 'package:swifttalk_frontend/features/contacts/presentation/pages/contact_page.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_bloc.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_event.dart';
import 'package:swifttalk_frontend/features/conversation/presentation/bloc/conversations_state.dart';
import 'package:swifttalk_frontend/features/messages/presentation/pages/message_page.dart';

class ConversationsPage extends StatefulWidget {
  const ConversationsPage({super.key});

  @override
  State<ConversationsPage> createState() => _ConversationsPageState();
}

class _ConversationsPageState extends State<ConversationsPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ConversationsBloc>(context).add(FetchConversations());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Messages',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 70,
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  // Search button action
                },
                icon: const Icon(Icons.search, size: 30),
              ),
              ElevatedButton(
                onPressed: () {
                  // Profil butonu aksiyonu
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  shape: const CircleBorder(),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://picsum.photos/200/300',
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Contacts',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildRecentContact("Emin", context),
                  _buildRecentContact("Muhammet", context),
                  _buildRecentContact("Ali", context),
                  _buildRecentContact("Mehmet", context),
                  _buildRecentContact("Mehmet", context),
                  _buildRecentContact("Mehmet", context),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: BlocBuilder<ConversationsBloc, ConversationsState>(
                  builder: (context, state) {
                    if (state is ConversationsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ConversationsLoaded) {
                      if (state.conversations.isEmpty) {
                        return const Center(
                          child: Text('No conversations found'),
                        );
                      }
                      return ListView.builder(
                        itemCount: state.conversations.length,
                        itemBuilder: (context, index) {
                          final conversation = state.conversations[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MessagePage(
                                    conversationId: conversation.id,
                                    userName: conversation.participantName,
                                  ),
                                ),
                              );
                            },
                            child: _buildMessageTile(
                              conversation.participantName,
                              conversation.lastMessage,
                              conversation.lastMessageTime,
                              context,
                            ),
                          );
                        },
                      );
                    } else if (state is ConversationsError) {
                      return Center(child: Text("saaaa ${state.message}"));
                    }
                    return const Center(child: Text('No conversations found'));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactPage()),
          );
        },
        backgroundColor: ColorConstants.icon,
        child: Image.asset('assets/icons/logo.ico', width: 30, height: 30),
      ),
    );
  }

  Widget _buildMessageTile(
    String name,
    String message,
    DateTime time,
    BuildContext context,
  ) {
    // Tarih formatı
    final now = DateTime.now();
    String formattedTime;
    if (now.year == time.year &&
        now.month == time.month &&
        now.day == time.day) {
      formattedTime = DateFormat('HH:mm').format(time);
    } else {
      formattedTime = DateFormat('dd/MM').format(time);
    }

    return ListTile(
      leading: const CircleAvatar(
        radius: 30,
        backgroundImage: NetworkImage('https://picsum.photos/200/300'),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      title: Text(
        name,
        style: Theme.of(context).textTheme.bodyLarge,
        overflow: TextOverflow.ellipsis, // 🔥 sığmazsa ...
      ),
      subtitle: Text(
        message,
        style: Theme.of(context).textTheme.bodySmall,
        overflow: TextOverflow.ellipsis, // 🔥 sığmazsa ...
        maxLines: 1, // tek satırda kessin
      ),
      trailing: Text(
        formattedTime,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: Colors.grey),
      ),
    );
  }

  Widget _buildRecentContact(String name, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorConstants.textPrimary,
              borderRadius: BorderRadius.circular(60),
            ),
            width: 85,
            height: 85,
            child: const Padding(
              padding: EdgeInsets.all(2.0),
              child: CircleAvatar(
                radius: 20, // boyutu buradan ayarlarsın
                backgroundColor: Colors.transparent,
                backgroundImage: NetworkImage('https://picsum.photos/200/300'),
              ),
            ),
          ),
          const SizedBox(height: 5), // avatar ile isim arası boşluk
          Text(
            name,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

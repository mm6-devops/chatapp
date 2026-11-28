import 'package:chatapp/Services/auth/auth_services.dart';
import 'package:chatapp/Services/chat/chat_service.dart';
import 'package:chatapp/components/chat_bubble.dart';
import 'package:chatapp/components/my_textfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class ChatPage extends StatefulWidget {
  final String receiverEmail;
  final String receiverID;
  const ChatPage({
    super.key,
    required this.receiverEmail,
    required this.receiverID,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageEditingController =
      TextEditingController();

  final ChatService _chatService = ChatService();
  final AuthServices _authServices = AuthServices();

  // add listener to focus node
  FocusNode myFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    myFocusNode.addListener(() {
      Future.delayed(Duration(milliseconds: 500), () => scrollDown());
    });

    Future.delayed(Duration(microseconds: 500), () => scrollDown());
  }

  @override
  void dispose() {
    myFocusNode.dispose();
    _messageEditingController.dispose();
    super.dispose();
  }

  final ScrollController _scrollController = ScrollController();
  void scrollDown() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: Duration(microseconds: 1),
      curve: Curves.fastOutSlowIn,
    );
  }

  void sendMessages() async {
    if (_messageEditingController.text.isNotEmpty) {
      await _chatService.sendMessage(
        widget.receiverID,
        _messageEditingController.text,
      );
    }
    _messageEditingController.clear();

    scrollDown();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.receiverEmail), centerTitle: true),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          _buildUserInput(),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    final currentUser = _authServices.getCurrentUser();
    if (currentUser == null) {
      return const Center(child: Text('Sign in to view messages.'));
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _chatService.getMessage(currentUser.uid, widget.receiverID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Unable to load messages: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final messages = snapshot.data!.docs
            .where((doc) {
              final message = doc.data()['message'];
              return message is String && message.isNotEmpty;
            })
            .map<Widget>((doc) => _buildMessageItem(doc, currentUser.uid))
            .toList();

        if (messages.isEmpty) {
          return const Center(child: Text('No messages yet'));
        }
        return ListView(controller: _scrollController, children: messages);
      },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc, String currentUserId) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    // is current user
    bool isCurrentUser =
        data['senderId'] == _authServices.getCurrentUser()!.uid;

    // get the align to all messages to the right side if current user logged in
    var alignment = isCurrentUser
        ? Alignment.centerRight
        : Alignment.centerLeft;

    return Container(
      alignment: alignment,
      child: Column(
        crossAxisAlignment: isCurrentUser
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          ChatBubble(
            message: data['message'],
            isCurrentUser: isCurrentUser,
            messageId: doc.id,
            userId: data['senderId'],
          ),
        ],
      ),
    );
  }

  Widget _buildUserInput() {
    return Container(
      margin: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: MyTextfield(
              controller: _messageEditingController,
              obscureText: false,
              hintText: 'Type a message',
              focusNode: myFocusNode,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green,
            ),
            margin: EdgeInsets.only(right: 20),
            child: IconButton(
              onPressed: sendMessages,
              icon: Icon(Icons.arrow_upward, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

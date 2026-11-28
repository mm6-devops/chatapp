import 'package:chatapp/Services/auth/auth_services.dart';
import 'package:chatapp/Services/chat/chat_service.dart';
import 'package:chatapp/components/my_drawer.dart';
import 'package:chatapp/components/user_tile.dart';
import 'package:chatapp/pages/chat_page.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final _chatService = ChatService();
  final _authService = AuthServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), centerTitle: true),
      drawer: MyDrawer(),
      body: _builderUserList(),
    );
  }

  // build a list of users except from current logged user
  Widget _builderUserList() {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: _chatService.getUsersStreamExcludingBlocked(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Unable to load users: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final currentUserId = _authService.getCurrentUser()?.uid;
        final users = snapshot.data!.where((userData) {
          final email = userData['email'];
          final userId = userData['uid'];
          return currentUserId != null &&
              email is String &&
              email.isNotEmpty &&
              userId is String &&
              userId.isNotEmpty &&
              userId != currentUserId;
        }).toList();

        if (users.isEmpty) {
          return const Center(child: Text('No other users found.'));
        }

        return ListView(
          children: users
              .map<Widget>(
                (userData) => _builderUserListIteam(userData, context),
              )
              .toList(),
        );
      },
    );
  }

  // build individual list tile for user
  Widget _builderUserListIteam(
    Map<String, dynamic> userData,
    BuildContext context,
  ) {
    final currentUser = _authService.getCurrentUser();
    final email = userData['email'];
    final userId = userData['uid'];

    if (currentUser == null ||
        email is! String ||
        email.isEmpty ||
        userId is! String ||
        userId.isEmpty ||
        userId == currentUser.uid) {
      return const SizedBox.shrink();
    }

    return UserTile(
      text: email,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ChatPage(receiverEmail: email, receiverID: userId),
          ),
        );
      },
    );
  }
}

import 'package:chatapp/Services/auth/auth_services.dart';
import 'package:chatapp/components/my_button.dart';
import 'package:chatapp/components/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailEditingController = TextEditingController();
  final TextEditingController _pwEditingController = TextEditingController();
  final TextEditingController _confirmPasswordEditingController =
      TextEditingController();
  final void Function()? onTap;
  RegisterPage({super.key, required this.onTap});

  void register(BuildContext context) async {
    final authServices = AuthServices();

    if (_pwEditingController.text == _confirmPasswordEditingController.text) {
      try {
        await authServices.signUpWithEmailPassword(
          _emailEditingController.text,
          _pwEditingController.text,
        );
      } catch (e) {
        if (!context.mounted) return;
        showDialog(
          context: context,
          builder: (context) => AlertDialog(title: Text(e.toString())),
        );
      }
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text('Password don\'t match')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          SizedBox(height: 25),
          Text(
            'Let\'s create an account for you',
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 25),

          MyTextfield(
            hintText: 'Email',
            obscureText: false,
            controller: _emailEditingController,
          ),
          SizedBox(height: 10),
          MyTextfield(
            hintText: 'Password',
            obscureText: true,
            controller: _pwEditingController,
          ),
          SizedBox(height: 10),

          MyTextfield(
            hintText: 'Confirm Password',
            obscureText: true,
            controller: _confirmPasswordEditingController,
          ),
          SizedBox(height: 10),
          MyButton(text: 'Register', onTap: () => register(context)),
          SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Already a member! ',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              GestureDetector(
                onTap: onTap,
                child: Text(
                  'Login now',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

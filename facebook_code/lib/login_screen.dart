
import 'package:facebook_code/basic_them.dart';
import 'home_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isHidden = true;
  final formKey = GlobalKey<FormState>();
  String? validateEmail(String? value){
    final email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    if(value == null || !email.hasMatch(value)) return 'Invalid Email';
    return null;

  }

  String? validatePassword(String? value) {
  final p = value ?? '';
  if (!p.contains(RegExp(r'[A-Z]'))) return 'Password should contain uppercase letters';
  if (!p.contains(RegExp(r'[a-z]'))) return 'Password should contain lowercase letters';
  if (!p.contains(RegExp(r'[0-9]'))) return 'Password should contain numbers';
  if (!p.contains(RegExp(r'[^A-Za-z0-9\s]'))) return 'Password should contain special characters';
  return null;
}
  InputDecoration fieldStyle(String hint, {Widget? suffix}) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color),
        );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColores.gray),
      filled: true,
      fillColor: const Color(0xFFF0F2F5),
      suffixIcon: suffix,
      enabledBorder: border(AppColores.gray),
      focusedBorder: border(AppColores.blue),
      errorBorder: border(AppColores.error),
      focusedErrorBorder: border(AppColores.error),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      Center(
                        child: Image.asset('assets/images/face_logo.jpg', width: 80),
                      ),
                      const SizedBox(height: 50),


                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        validator: validateEmail,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: fieldStyle('Mobile Number or Email address'),
                      ),
                      const SizedBox(height: 16),


                      TextFormField(
                      obscureText: isHidden,
                      validator: validatePassword,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      decoration: fieldStyle(
                        'Password',
                        suffix: IconButton(
                        icon: Icon(
                          isHidden ? Icons.visibility_off : Icons.visibility,
                          color: AppColores.gray,
                        ),
                        onPressed: () {
                          setState(() {
                            isHidden = !isHidden;
                                });
                              },
                            ),
                          ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          if(formKey.currentState!.validate()){
                            Navigator.pushReplacement(
                              context,
                             MaterialPageRoute(builder: (context) => const HomeScreen()),
                            );
                  
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColores.blue,
                          foregroundColor: AppColores.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Login'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Forgotten Password ?',
                          style: TextStyle(color: AppColores.gray),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
             Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColores.white,
                      foregroundColor: AppColores.blue,
                      side: const BorderSide(color: AppColores.blue),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Create Account'),
                  ),
                  const SizedBox(height: 12),
                  Image.asset('assets/images/meta_logo.png', height: 26),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


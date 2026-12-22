
import 'package:facebook_code/login_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'basic_them.dart';


void main() {
  runApp(FaceBook());
}
class FaceBook extends StatelessWidget{
  const FaceBook({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashScreen(),
    );
  }

}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.white,
      body: SafeArea(
        child: Column(
          children: [
              Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/face_logo.jpg',
                width: 100,
              ),
            ),
          ),
         
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child:Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('from',
                style: TextStyle(
                  color: AppColores.gray,

                ),
                ),
               
                Image.asset(
              'assets/images/meta_logo.png',
              width: 80,
            ),
              ],
            ) 
          ),
          ],

      )
      
      ),

    );
    
  }
}


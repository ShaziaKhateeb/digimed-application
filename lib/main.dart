import 'package:digimedindia/firebase_options.dart';
import 'package:digimedindia/screens/auth/login_screen.dart';
import 'package:digimedindia/screens/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // flutter_translate delegate
  final delegate = await LocalizationDelegate.create(
    fallbackLocale: 'en',
    supportedLocales: ['en', 'hi', 'es'],
  );

  runApp(LocalizedApp(delegate, const DigiMedIndia()));
}

// Dummy OnlineDoctorScreen implementation to fix the error
class OnlineDoctorScreen extends StatelessWidget {
  const OnlineDoctorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Online Doctor')),
      body: const Center(child: Text('Online Doctor Screen')),
    );
  }
}

// Dummy EmergencySosScreen implementation to fix the error
class EmergencySosScreen extends StatelessWidget {
  const EmergencySosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency SOS')),
      body: const Center(child: Text('Emergency SOS Screen')),
    );
  }
}

class DigiMedIndia extends StatefulWidget {
  const DigiMedIndia({super.key});
  @override
  State<DigiMedIndia> createState() => _DigiMedIndiaState();
}

class _DigiMedIndiaState extends State<DigiMedIndia> {
  // Controllers for the single login page
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  // ---------- Auth actions ----------
  Future<void> _onLogin() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
  }

  void _onSignup() {
    // Optional: navigate to a separate sign-up page if you add one later
    // Navigator.pushNamed(context, '/signup');
  }

  void _onForgot() {
    // Optional: navigate to your forgot-password flow
    // Navigator.pushNamed(context, '/forgot');
  }
  // ----------------------------------

  @override
  Widget build(BuildContext context) {
    final localizationDelegate = LocalizedApp.of(context).delegate;

    return LocalizationProvider(
      state: LocalizationProvider.of(context).state,
      child: MaterialApp(
        routes: {
  '/online-doctor': (_) => const OnlineDoctorScreen(), // create this screen if not present
  '/emergency-sos': (_) => const EmergencySosScreen(), // create this screen if not present
},
        debugShowCheckedModeBanner: false,
        // Core Flutter localization delegates
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: localizationDelegate.supportedLocales,
        locale: localizationDelegate.currentLocale,

        // Inject flutter_translate delegate
        builder: (context, child) {
          return Localizations.override(
            context: context,
            delegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              localizationDelegate,
            ],
            child: child,
          );
        },

        // Auth gate
        home: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasData) {
              return const Home();
            }
            // Single centered Login page
            return LoginScreen(
              emailController: _emailCtrl,
              passwordController: _passwordCtrl,
              nameController: null,        // keep null to hide Name field
              onLogin: _onLogin,
              onSignup: _onSignup,
              onForgotPassword: _onForgot,
            );
          },
        ),
      ),
    );
  }
}

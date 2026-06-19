import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:lively_works/screen/landingpage.dart';
import 'package:lively_works/signup.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool isGoogleLoading = false;

  String name = '';
  String lastname = '';
  String email = '';
  String gender = '';
  String username = '';
  String image = '';

  Future<void> login() async {
    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': usernameController.text.trim(),
          'password': passwordController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      setState(() {
        name = data['firstName'] ?? '';
        lastname = data['lastName'] ?? '';
        email = data['email'] ?? '';
        gender = data['gender'] ?? '';
        username = data['username'] ?? '';
        image = data['image'] ?? '';
      });

      if (response.statusCode == 200) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => LandingPage(
              gender: gender,
              username: username,
              email: email,
              lastName: lastname,
              firstname: name,
              image: image,
            ),
          ),
        );
      } else {
        _showError('Invalid Username or Password');
      }
    } catch (e) {
      if (mounted) _showError('Login failed: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

Future<void> signInWithGoogle() async {
  setState(() => isGoogleLoading = true);

  try {
    User? user;

    if (kIsWeb) {
      final provider = GoogleAuthProvider();
      provider.addScope('email');
      provider.addScope('profile');
      final userCredential =
          await FirebaseAuth.instance.signInWithPopup(provider);
      user = userCredential.user;
    } else {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize(
        serverClientId: 'YOUR_REAL_WEB_CLIENT_ID.apps.googleusercontent.com',
      );

      try {
        await googleSignIn.disconnect();
      } catch (_) {}

      if (!googleSignIn.supportsAuthenticate()) {
        _showError('Google Sign-In is not supported on this platform');
        return;
      }

      GoogleSignInAccount googleUser;
      try {
        googleUser = await googleSignIn.authenticate();
      } on GoogleSignInException catch (e) {
        if (e.code == GoogleSignInExceptionCode.canceled) return;
        _showError('Google sign-in failed: ${e.description}');
        return;
      }

      // ✅ Get accessToken via authorizeScopes
      final GoogleSignInClientAuthorization authorization =
          await googleUser.authorizationClient.authorizeScopes(
        ['email', 'profile', 'openid'],
      );

      // ✅ Get idToken via authorizeServer (requires serverClientId set above)
      final GoogleSignInServerAuthorization? serverAuth =
          await googleUser.authorizationClient.authorizeServer(
        ['email', 'profile', 'openid'],
      );

      // ✅ GoogleAuthProvider.credential only accepts idToken and/or accessToken
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: authorization.accessToken,
        //idToken: serverAuth?.idToken, // idToken from server auth, may be null
      );

      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      user = userCredential.user;
    }

    if (!mounted || user == null) return;

    final nameParts =
        (user.displayName ?? '').trim().split(RegExp(r'\s+'));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LandingPage(
          firstname: nameParts.isNotEmpty ? nameParts.first : '',
          lastName:
              nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          email: user!.email ?? '',
          username: user.displayName ?? user.email ?? '',
          gender: '',
          image: user.photoURL ?? '',
        ),
      ),
    );
  } on FirebaseAuthException catch (error) {
    if (!mounted) return;
    _showError(error.message ?? 'Authentication failed');
  } catch (error) {
    if (!mounted) return;
    _showError('Google sign-in failed: $error');
  } finally {
    if (mounted) setState(() => isGoogleLoading = false);
  }
}

void _showError(String message) {
  // Remove the print with 000000000 prefix
  if (!mounted) return;
  print('000000000$message');
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));
}
// DELETE the entire _getIdToken helper — it's no longer needed
/// Helper: extracts the raw ID token from the account's server authorization,
/// which is what Firebase credential needs.
Future<String?> _getIdToken(GoogleSignInAccount googleUser) async {
  try {
    final serverAuth = await googleUser.authorizationClient.authorizeServer([
      'email',
      'profile',
      'openid',
    ]);
    // serverAuth.serverAuthCode is the auth code; idToken comes via
    // authorizationHeaders — use nonce-based flow for idToken
    final headers = await googleUser.authorizationClient.authorizationHeaders([
      'email',
      'profile',
      'openid',
    ]);
    return headers?['Authorization']?.replaceFirst('Bearer ', '');
  } catch (_) {
    return null;
  }
}
 

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xffF8F9F5);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// Logo Circle
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(-6, -6),
                        blurRadius: 12,
                      ),
                      BoxShadow(
                        color: Color(0xFFD0D3CC),
                        offset: Offset(6, 6),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.auto_graph,
                    size: 35,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Welcome ",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Sign in to continue your analytics journey",
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 50),

              /// Username Field
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Color(0xFFD0D3CC),
                      offset: Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(Icons.person_outline),
                    hintText: "Username",
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Password Field
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Color(0xFFD0D3CC),
                      offset: Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(Icons.lock_outline),
                    hintText: "Password",
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Login Button
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xffD9F26E),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-4, -4),
                      blurRadius: 8,
                    ),
                    BoxShadow(
                      color: Color(0xFFBACB67),
                      offset: Offset(4, 4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: isLoading ? null : login,
                    child: Center(
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.black)
                          : const Text(
                              "LOGIN",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade400)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text("OR"),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade400)),
                ],
              ),

              const SizedBox(height: 30),

              /// Google Button
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Color(0xFFD0D3CC),
                      offset: Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    key: const Key('google-sign-in-button'),
                    borderRadius: BorderRadius.circular(30),
                    onTap: isGoogleLoading ? null : signInWithGoogle,
                    child: Center(
                      child: isGoogleLoading
                          ? const CircularProgressIndicator(
                              color: Colors.black)
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.g_mobiledata, size: 40),
                                SizedBox(width: 8),
                                Text(
                                  "Continue with Google",
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

               
                Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Dont have an account? "),
                  InkWell(onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));
                  },
                    child: Text(
                         "Sign Up",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                  ),
                  ],
                ),
              
            ],
          ),
        ),
      ),
    );
  }
}
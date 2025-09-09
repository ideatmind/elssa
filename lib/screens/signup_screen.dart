import 'package:elssa/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'google_auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isFocused = false;
  bool _isLoading = false;
  bool _showOtherOptions = false;
  String selectedCountry = 'US';
  final TextEditingController phoneController = TextEditingController();

  final Map<String, Map<String, String>> countries = {
    'US': {'name': 'USA', 'code': '+1', 'flag': '🇺🇸'},
    'CA': {'name': 'Canada', 'code': '+1', 'flag': '🇨🇦'},
    'GB': {'name': 'UK', 'code': '+44', 'flag': '🇬🇧'},
    'IN': {'name': 'India', 'code': '+91', 'flag': '🇮🇳'},
    'AU': {'name': 'Australia', 'code': '+61', 'flag': '🇦🇺'},
    'DE': {'name': 'Germany', 'code': '+49', 'flag': '🇩🇪'},
  };

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final UserCredential? userCredential = await GoogleAuthService.signInWithGoogle();

      if (userCredential != null) {
        // Successfully signed in
        final User user = userCredential.user!;

        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Welcome ${user.displayName ?? 'User'}!'),
              backgroundColor: Colors.green,
            ),
          );

          // Navigate to home screen or dashboard
          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(builder: (_) => HomeScreen()),
          // );
        }
      } else {
        // Sign-in was cancelled or failed
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Google sign-in cancelled or failed'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Handle errors
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.55,
              child: SvgPicture.asset(
                'images/signup_background.svg',
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  Text(
                    "Your Home Services Expert",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 8),

                  Text(
                    _showOtherOptions
                        ? "Choose your preferred sign up method"
                        : "Continue with Phone Number",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 31),

                  // Show other options when requested
                  if (_showOtherOptions) ...[
                    // Facebook signup
                    Container(
                      height: 63,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: const Color(0xff7583CA),
                        borderRadius: BorderRadius.circular(38),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Text(
                            'CONTINUE WITH FACEBOOK',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Positioned(
                            left: 30,
                            child: SvgPicture.asset(
                              'images/facebook.svg',
                              height: 24,
                              width: 24,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Google signup
                    GestureDetector(
                      onTap: _isLoading ? null : _handleGoogleSignIn,
                      child: Container(
                        height: 63,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(38),
                          border: Border.all(color: Colors.grey, width: 2),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (_isLoading)
                              CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                              )
                            else
                              Text(
                                'CONTINUE WITH GOOGLE',
                                style: GoogleFonts.inter(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            if (!_isLoading)
                              Positioned(
                                left: 28,
                                child: SvgPicture.asset(
                                  'images/google.svg',
                                  height: 24,
                                  width: 24,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      'OR CONTINUE WITH PHONE NUMBER',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 20),
                  ],

                  // country and phone textfield
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey.shade50,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectedCountry,
                                isExpanded: true,
                                icon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
                                items: countries.entries.map((entry) {
                                  return DropdownMenuItem<String>(
                                      value: entry.key,
                                      child: Row(
                                        children: [
                                          Text(
                                            entry.value['flag']!,
                                            style: TextStyle(fontSize: 18),
                                          ),
                                          SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              '(${entry.value['name']!}) ${entry.value['code']!}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      )
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedCountry = newValue!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),

                        // Divider between country and phone number
                        Container(
                          height: 40,
                          width: 1,
                          color: Colors.grey.shade300,
                        ),

                        Expanded(
                          flex: 3,
                          child: Focus(
                            onFocusChange: (hasFocus) {
                              setState(() {
                                _isFocused = hasFocus;
                              });
                            },
                            child: TextField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              style: TextStyle(fontSize: 16),
                              decoration: InputDecoration(
                                hintText: 'Enter Mobile Number',
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 16,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // signup button
                  GestureDetector(
                    onTap: () {
                      // Handle phone number signup
                    },
                    child: Container(
                      height: 63,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(38)
                      ),
                      child: Center(child: Text('SIGN UP', style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600
                      ),)),
                    ),
                  ),

                  SizedBox(height: 12,),

                  // other login options toggle
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showOtherOptions = !_showOtherOptions;
                      });
                    },
                    child: Text(
                      _showOtherOptions ? 'HIDE OTHER OPTIONS' : 'VIEW OTHER OPTIONS',
                      style: GoogleFonts.inter(
                          color: Colors.lightBlue,
                          fontSize: 13,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ),

                  SizedBox(height: 31,),

                  // already account
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
                    },
                    child: Container(
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('ALREADY HAVE AN ACCOUNT?', style: TextStyle(
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w500
                          ),),
                          SizedBox(width: 4,),
                          Text('LOGIN', style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w500
                          ),)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }
}
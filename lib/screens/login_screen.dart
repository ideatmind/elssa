import 'package:elssa/screens/otp_verification.dart';
import 'package:elssa/screens/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'google_auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isFocused = false;
  bool _isLoading = false;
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Custom back button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 62),

              Text(
                'Welcome Back!',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 62),

              // Facebook login
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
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

              // Google login with loading state
              GestureDetector(
                onTap: _isLoading ? null : _handleGoogleSignIn,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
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

              SizedBox(height: 65,),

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

              // country and phone textfield
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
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

              SizedBox(height: 25,),

              // login button
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> OtpVerification()));
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  height: 63,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(38)
                  ),
                  child: Center(child: Text('LOG IN', style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w600
                  ),)),
                ),
              ),

              SizedBox(height: 22,),

              Text('Forgot Password?', style: GoogleFonts.inter(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14
              ),),

              SizedBox(height: 45,),

              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen()));
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("DON'T HAVE AN ACCOUNT? ", style: TextStyle(
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500
                      ),),
                      SizedBox(width: 4,),
                      Text('SIGN UP', style: TextStyle(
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
      ),
    );
  }
}
import 'package:elssa/otp_textfield.dart';
import 'package:elssa/screens/location_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                SizedBox(
                  width: 166,
                  height: 187,
                  child: Image.asset(
                    'images/otp.png',
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 65),

                Text('OTP Verification', style: GoogleFonts.raleway(
                  fontSize: 30,
                  fontWeight: FontWeight.w600
                ),),

                const SizedBox(height: 35),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Enter the OTP Sent To  ', style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w500
                    ),),

                    Text('+1 8208646135', style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.bold
                    ),),
                  ],
                ),

                const SizedBox(height: 60),

                OtpTextField(
                  length: 4,
                  onCompleted: (otp) {
                    print("OTP Entered: $otp");

                  },
                  onChanged: (currentOtp) {

                  },
                ),

                SizedBox(height: 30,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("OTP Not Received? ", style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500
                    ),),
                    SizedBox(width: 4,),
                    Text('RESEND OTP', style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500
                    ),),
                  ],
                ),

                SizedBox(height: 35,),

                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> LocationScreen()));
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 63,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(38)
                    ),
                    child: Center(child: Text('VERIFY & CONTINUE', style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600
                    ),)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
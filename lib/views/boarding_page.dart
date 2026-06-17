import 'package:ca_store/views/signin_page.dart';
import 'package:ca_store/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BoardingPage extends StatelessWidget {
  const BoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // kasih jarak antar widget
              SizedBox(height: 40),
              Padding(
                padding: EdgeInsets.only(top: 280),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Wellcome to Ca store !",
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                      Text(
                        "With long experience  in the audio industry, we create the best quality products",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  // Icon(Icons.notification_add, color: Colors.black),
                  CustomButton(
                    onPressed: () {
                      Navigator.push(context, 
                          MaterialPageRoute(builder: (context) => SigninPage()));
                    },
                    textButton: "GET STARTED",
                    colorBtn: Colors.yellow.shade600,
                    colorText: Colors.black,
                    heightBtn: 40,
                    widthBtn: 330,
                    radiusBorder: 5,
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

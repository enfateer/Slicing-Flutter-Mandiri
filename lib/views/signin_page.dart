import 'package:ca_store/views/boarding_page.dart';
import 'package:ca_store/views/signup_page.dart';
import 'package:ca_store/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SigninPage extends StatelessWidget {
  const SigninPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    child: Icon(Icons.location_on_outlined, size: 20),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 1),
                    child: Text(
                      "Hanoi, Vietnam",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 0),
                          child: Text(
                            "let's Sign You In",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        children: [
                          Text(
                            "Welcome back, you've been missed!",
                            style: GoogleFonts.dmSans(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Username or Email",
                      style: GoogleFonts.dmSans(
                        color: Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.person_outlined),
                        Padding(
                          padding: const EdgeInsets.only(left: 9),
                          child: Text(
                            "Username",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 30),
                    Text(
                      "Password",
                      style: GoogleFonts.dmSans(
                        color: Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.lock_outline_rounded),
                        Padding(
                          padding: const EdgeInsets.only(left: 9),
                          child: Text("********", style: GoogleFonts.dmSans()),
                        ),
                        Spacer(),
                        Icon(Icons.remove_red_eye),
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 50),
                    CustomButton(
                      textButton: "SIGN IN",
                      colorBtn: Colors.yellow.shade600,
                      colorText: Colors.black,
                      heightBtn: 40,
                      widthBtn: 330,
                      radiusBorder: 5,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BoardingPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

              // Pindah ke Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an Agccount? ",
                    style: GoogleFonts.dmSans(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupPage(),
                      ),
                    ),
                    child: Text(
                      "Sign Up",
                      style: GoogleFonts.dmSans(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
                      SizedBox(height: 25),

                      SizedBox(
                        width: 330,
                        height: 40,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(context, 
                            MaterialPageRoute(builder: (context) => SignupPage()));
                          }, 
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),    
                            
                          ),
                          icon: Icon(Icons.facebook, color: Colors.white),
                          label: Text(
                            "Connect with Facebook",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

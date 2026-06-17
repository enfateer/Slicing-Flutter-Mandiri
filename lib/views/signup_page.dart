import 'package:ca_store/views/boarding_page.dart';
import 'package:ca_store/views/home_page.dart';
import 'package:ca_store/views/signin_page.dart'; // Import halaman sign in
import 'package:ca_store/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Lokasi
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 20),
                  const SizedBox(width: 5),
                  Text(
                    "Hanoi, Vietnam",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              Text(
                "Getting Started",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Create an account to continue!",
                style: GoogleFonts.dmSans(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),

              // Bagian ListTile Input
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  "Email",
                  style: GoogleFonts.dmSans(fontSize: 12, color: Colors.grey),
                ),
                subtitle: Row(
                  children: [
                    const Icon(Icons.email_outlined, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "heloo@example.com",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),

              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  "Username",
                  style: GoogleFonts.dmSans(fontSize: 12, color: Colors.grey),
                ),
                subtitle: Row(
                  children: [
                    const Icon(Icons.person_outline, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "Jacob Torette",
                      style: GoogleFonts.dmSans(color: Colors.black),
                    ),
                    const Spacer(),
                    const Icon(Icons.check, color: Colors.green, size: 20),
                  ],
                ),
              ),
              const Divider(),

              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  "Password",
                  style: GoogleFonts.dmSans(fontSize: 12, color: Colors.grey),
                ),
                subtitle: Row(
                  children: [
                    const Icon(Icons.lock_outline, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "********",
                      style: GoogleFonts.dmSans(color: Colors.black),
                    ),
                    const Spacer(),
                    const Icon(Icons.remove_red_eye_outlined, size: 20),
                  ],
                ),
              ),
              const Divider(),

              const SizedBox(height: 20),

              // Syarat & Ketentuan (Anti-Overflow)
              Row(
                children: [
                  const Icon(Icons.check_box, color: Colors.blue),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "By creating an account, you agree to our Term & Conditions",
                      style: GoogleFonts.dmSans(fontSize: 14),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Tombol Sign Up (Gunakan double.infinity agar selebar layar)
              SizedBox(
                // width: double.infinity,
                child: CustomButton(
                  textButton: "SIGN UP",
                  colorBtn: Colors.yellow.shade600,
                  colorText: Colors.black,
                  heightBtn: 40,
                  widthBtn: 330,
                  radiusBorder: 8,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BoardingPage(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Pindah ke Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: GoogleFonts.dmSans(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SigninPage(),
                      ),
                    ),
                    child: Text(
                      "Sign In",
                      style: GoogleFonts.dmSans(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Facebook Button
              SizedBox(
                width: 330,
                height: 40,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1877F2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.facebook, color: Colors.white),
                  label: const Text(
                    "Connect with Facebook",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

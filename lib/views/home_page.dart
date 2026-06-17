import 'package:ca_store/views/boarding_page.dart';
import 'package:ca_store/views/category_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.notes_rounded, size: 30),
                  Row(
                    children: [
                      Icon(Icons.qr_code_scanner, size: 20),
                      SizedBox(width: 5),
                      Text(
                        "Scan",
                        style: GoogleFonts.dmSans(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),

              Text(
                "Browse by Categories",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 220,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context, 
                    MaterialPageRoute(builder: (context) => CategoryPage()));
                  },
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                  
                    children: [
                      _buildCategoryCard(
                        "Speakers",
                        "100+ Product",
                        Icons.speaker,
                      ),
                      _buildCategoryCard(
                        "Headphones",
                        "15+ Product",
                        Icons.headphones,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              Center(
                child: Text(
                  "Recommended for You",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.85,
                children: [
                  _buildProductCard("Beosound 1", "\$1,600"),
                  _buildProductCard("Beolit 17", "\$550"),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildCategoryCard(String title, String count, IconData icon) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.black87),
          SizedBox(height: 15),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            count,
            style: GoogleFonts.dmSans(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(String name, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.audiotrack, size: 50),
          SizedBox(height: 10),
          Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          Text(price, style: GoogleFonts.dmSans(color: Colors.grey)),
        ],
      ),
    );
  }

  // Tambahkan BuildContext context di dalam kurung
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Widget Home... (tetap sama)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD740),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                const Icon(Icons.home, color: Colors.black87),
                const SizedBox(width: 8),
                Text(
                  "Home",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Icon(Icons.search, size: 28, color: Colors.black54),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CategoryPage()),
              );
            },
            child: Stack(
              children: [
                const Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: 28,
                    color: Colors.black54,
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      "1",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const BoardingPage()), // Ganti ProfilePage dengan nama class tujuanmu
    );
  },
  child: const Icon(
    Icons.person_outline, 
    size: 28, 
    color: Colors.black54,
  ),
),
        ],
      ),
    );
  }
}

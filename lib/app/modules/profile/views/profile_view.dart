import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: Text('Profil', style: GoogleFonts.inter(color: const Color(0xFF1B5E20))),
        backgroundColor: const Color(0xFFFFF8E1),
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Halaman Profil Petani 🍃',
          style: GoogleFonts.inter(fontSize: 16, color: Colors.grey[700]),
        ),
      ),
    );
  }
}

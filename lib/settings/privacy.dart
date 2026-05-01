import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A3D7C)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Kebijakan Privasi',
          style: TextStyle(
            color: Color(0xFF1A3D7C),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Besar
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
                children: [
                  TextSpan(
                    text: 'Privasi Anda\nAdalah ',
                    style: TextStyle(color: Color(0xFF1A3D7C)),
                  ),
                  TextSpan(
                    text: 'Prioritas',
                    style: TextStyle(
                      color: Color(0xFFC67C4E),
                    ), // Warna cokelat/oranye tua
                  ),
                  TextSpan(
                    text: '\nKami.',
                    style: TextStyle(color: Color(0xFF1A3D7C)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Paragraf 1
            _buildContentText(
              'Kami menghargai dan melindungi privasi setiap pengguna aplikasi ini. Informasi yang dikumpulkan hanya digunakan untuk mendukung pengalaman belajar yang lebih baik dan tidak akan dibagikan kepada pihak ketiga tanpa persetujuan pengguna.',
            ),
            const SizedBox(height: 24),

            // Paragraf 2
            _buildContentText(
              'Data yang dikumpulkan dapat meliputi aktivitas penggunaan aplikasi, progress pembelajaran, serta interaksi dengan fitur yang tersedia. Data tersebut digunakan untuk meningkatkan kualitas layanan, memberikan rekomendasi materi, dan mengembangkan fitur yang lebih relevan.',
            ),
            const SizedBox(height: 24),

            // Paragraf 3
            _buildContentText(
              'Kami berkomitmen untuk menjaga keamanan data pengguna dengan menerapkan langkah-langkah perlindungan yang sesuai. Dengan menggunakan aplikasi ini, pengguna dianggap telah memahami dan menyetujui kebijakan privasi yang berlaku.',
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildContentText(String text) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: TextStyle(
        fontSize: 15,
        color: Colors.grey[700],
        height: 1.6,
        letterSpacing: 0.3,
      ),
    );
  }
}

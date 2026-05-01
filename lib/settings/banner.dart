import 'package:flutter/material.dart';

class BannerPage extends StatelessWidget {
  const BannerPage({super.key});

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
          'Banner',
          style: TextStyle(
            color: Color(0xFF1A3D7C),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PENCAPAIAN\nDIGITAL.',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A3D7C),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Kurasi eksklusif lencana dan banner pencapaian akademis Anda. Setiap elemen mewakili dedikasi, keahlian, dan pengakuan formal dari kurikulum KERIS.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionTitle('Sistem Verified'),
            const SizedBox(height: 16),

            // CONTOH PEMANGGILAN DENGAN GAMBAR
            _buildAchievementCard(
              'Web Beginner',
              'LEVEL 1',
              'VERIFIED',
              'assets/images/banner_begin.png', // Sesuaikan dengan nama file Anda
              const Color(0xFFE3F2FD),
              isLocked: false,
            ),
            _buildAchievementCard(
              'Web Professional',
              'LEVEL 2',
              'VERIFIED',
              'assets/images/banner_prof.png', // Sesuaikan dengan nama file Anda
              const Color(0xFFE3F2FD),
              isLocked: false,
            ),
            _buildAchievementCard(
              'Web Expert',
              'LEVEL 3',
              'LOCKED',
              'assets/images/banner_expert.png', // Placeholder gambar saat terkunci
              Colors.grey[200]!,
              isLocked: true,
            ),

            const SizedBox(height: 32),
            _buildSectionTitle('Mentor Verified'),
            const SizedBox(height: 16),
            _buildAchievementCard(
              'Web Signature Beginner',
              'LEVEL 1',
              'VERIFIED',
              'assets/images/web_sig.png',
              const Color(0xFFF3E5F5),
              isLocked: false,
            ),
            _buildAchievementCard(
              'Web Signature Professional',
              'LEVEL 2',
              'VERIFIED',
              'assets/images/web_sig_prof.png',
              const Color(0xFFF3E5F5),
              isLocked: false,
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A3D7C),
          ),
        ),
        const SizedBox(height: 4),
        Container(width: 40, height: 3, color: Color(0xFFC67C4E)),
      ],
    );
  }

  Widget _buildAchievementCard(
    String title,
    String level,
    String status,
    String imagePath,
    Color bgColor, {
    bool isLocked = false,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Bagian Gambar Banner
          Opacity(
            opacity: isLocked ? 0.4 : 1.0,
            child: Container(
              height: 80,
              width: 180,
              decoration: BoxDecoration(
                color: isLocked ? Colors.grey[300] : bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  // Jika gambar tidak ditemukan, tampilkan ikon default
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.workspace_premium,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            level,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A3D7C),
            ),
          ),
          const SizedBox(height: 12),
          // Logika Status Verified atau Ikon Gembok
          isLocked
              ? const Icon(Icons.lock_outline, color: Colors.grey, size: 20)
              : Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EFFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A3D7C),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

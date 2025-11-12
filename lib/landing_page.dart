import 'package:flutter/material.dart';
import 'package:flutter_application_1/form_login.dart';

// Definisi model data untuk setiap halaman onboarding
class OnboardingContent {
  final Color placeholderColor;
  final String title;
  final String description;

  OnboardingContent({
    required this.placeholderColor,
    required this.title,
    required this.description,
  });
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  // PageController untuk mengontrol perpindahan halaman di PageView
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _numPages = 4; // Total 4 halaman

  // Daftar data untuk 4 halaman onboarding
  final List<OnboardingContent> _onboardingData = [
    OnboardingContent(
      placeholderColor: const Color(0xFFADBBC4), // Abu-abu kebiruan
      title: 'All your favorites',
      description: 'Get all your loved foods in one once place, you just place the orer we do the rest',
    ),
    OnboardingContent(
      placeholderColor: const Color(0xFFB5D3A2), // Hijau muda
      title: 'Fast Delivery',
      description: 'We prioritize speed, so your order arrives fresh and on time, every time.',
    ),
    OnboardingContent(
      placeholderColor: const Color(0xFFF9C3A0), // Krem oranye
      title: 'Easy Payment',
      description: 'Multiple easy payment options are available for a seamless transaction experience.',
    ),
    OnboardingContent(
      placeholderColor: const Color(0xFFC4ADAD), // Abu-abu kemerahan
      title: 'Enjoy Your Meal!',
      description: 'Sit back, relax, and enjoy your delicious food delivered right to your door.',
    ),
  ];

  // Definisi warna yang digunakan dalam desain
  static const Color primaryColor = Color(0xFFF07E3F); // Oranye untuk tombol
  
  // Fungsi navigasi untuk pindah ke LoginPage
  void _goToLoginPage() {
    // Navigasi ke LoginPage menggunakan pushReplacement
    // Catatan: Asumsi LoginPage sudah tersedia (diimport/didefinisikan di tempat lain)
    // Jika tidak ada error di project Anda, berarti import sudah benar.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        // Ganti 'LoginPage()' dengan widget halaman login Anda yang sudah ada
        // jika Anda memiliki nama class yang berbeda.
        builder: (context) => const LoginPage(),
      ),
    );
  }

  // Fungsi helper untuk membuat indikator titik
  Widget _buildDot(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: 8.0,
      height: 8.0,
      decoration: BoxDecoration(
        color: _currentPage == index ? primaryColor : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }

  // Widget untuk membangun tampilan setiap halaman
  Widget _buildPageItem(OnboardingContent content) {
    // Gaya teks untuk Judul dan Deskripsi
    final titleStyle = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.grey.shade800,
    );
    final descriptionStyle = TextStyle(
      fontSize: 14,
      color: Colors.grey.shade600,
      height: 1.5,
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // 1. Placeholder Gambar (Kotak dengan Rounded Corner)
        Container(
          width: 250,
          height: 280,
          decoration: BoxDecoration(
            color: content.placeholderColor,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        
        const SizedBox(height: 50),
        
        // 2. Judul
        Text(
          content.title,
          textAlign: TextAlign.center,
          style: titleStyle,
        ),
        
        const SizedBox(height: 16),
        
        // 3. Deskripsi
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            content.description,
            textAlign: TextAlign.center,
            style: descriptionStyle,
          ),
        ),
        
        const SizedBox(height: 30),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tentukan apakah ini halaman terakhir
    bool isLastPage = _currentPage == _numPages - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            children: <Widget>[
              // Bagian Konten Utama (PageView)
              Expanded(
                child: PageView.builder(
                  physics: const ClampingScrollPhysics(), // Untuk mencegah overscroll
                  controller: _pageController,
                  itemCount: _numPages,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildPageItem(_onboardingData[index]);
                  },
                ),
              ),

              // 4. Indikator Titik (Dot Indicator) - Di luar PageView agar statis
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_numPages, (index) => _buildDot(index)),
              ),

              // Bagian Bawah (Tombol Aksi)
              const SizedBox(height: 20),
              
              // 5. Tombol NEXT/START (Elevated Button, Oranye)
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (isLastPage) {
                      _goToLoginPage(); 
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOut,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    isLastPage ? 'START' : 'NEXT', // Teks berubah di halaman terakhir
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // 6. Tombol SKIP (Text Button)
              isLastPage
                  ? const SizedBox(height: 16) // Sisakan ruang kosong jika tombol Skip tidak ada
                  : TextButton(
                      onPressed: () {
                        // Tombol SKIP tidak melakukan navigasi (sesuai permintaan user)
                        // Pilihan: Langsung ke halaman terakhir
                        _pageController.jumpToPage(_numPages - 1);
                        debugPrint('SKIP pressed, jumped to last page.');
                      },
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade500,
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
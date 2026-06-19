import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:from_css_color/from_css_color.dart';


class Page2 extends StatelessWidget {
  const Page2({super.key});

  Widget buildSection(String title, Widget content) { //judul 
    return Container(
      width: double.infinity, //lebar penuh
      margin: const EdgeInsets.only(bottom: 15), //ngasih jarak ke bawah
      child: Column( //ngatur isi section
        children: [
          // HEADER
          Container( //kotak header
            width: double.infinity,
            padding: const EdgeInsets.all(16), //jarak biar ga mepet
            decoration: const BoxDecoration(
              color: Color(0xFF4E342E),
              borderRadius: BorderRadius.only( //sudut atas melengkung
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Text( //nampilin judul
              title,
              style: const TextStyle(
                fontFamily: 'serif',
                color: Colors.white,
                fontWeight: FontWeight.w600, //font tebel
                fontSize: 18,
                letterSpacing: 1.5,
              ),
            ),
          ),

          // BODY
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFF6D4C41),
              borderRadius: BorderRadius.only( //sudut bawah melengkung
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            child: content,
          ),
        ],
      ),
    );
  }

  final TextStyle bodyStyle = const TextStyle( // style default bat semua teks isinya
    fontFamily: 'serif',
    color: Colors.white70,
    fontSize: 15,
    height: 1.6, // jarak antar baris (biar nyaman dibaca)
    letterSpacing: 0.5,
  );

  @override
  Widget build(BuildContext context) { //fungsi ubuat nampilin ui
    return Scaffold( //kerangka halaman
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/estetik.png'),
            fit: BoxFit.cover, //nutupin layar fill
          ),
        ),
        child: SingleChildScrollView( //biar bisa discroll kebawah
          padding: const EdgeInsets.all(20),
          child: Column( //semua isi disusun kebawah
            children: [
              const SizedBox(height: 40),

              // FOTO
              const CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage('images/alma.png'),
              ),

              const SizedBox(height: 15),

              // NAMA
              Text(
                "Almaqvirra Putri Rhamadani",
                 textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      color: fromCssColor('#5C4F4A'),
                      fontWeight: FontWeight.w500, //ketebelan 
                      fontStyle: FontStyle.italic,
                      letterSpacing: 2, //jarak antar huruf
                      shadows: const [
                        Shadow(
                      blurRadius: 2,
                      color: Colors.black26,
                      offset: Offset(1, 1),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ABOUT
              buildSection(
                "About",
                Text(
                  "Halo, perkenalkan, saya Almaqvirra. Saya pelajar di SMK Wikrama Bogor yang punya ketertarikan di dunia teknologi dan desain. Saya orangnya suka coba hal baru, apalagi yang berhubungan dengan coding atau bikin tampilan aplikasi biar kelihatan lebih menarik. Saya juga termasuk orang yang cukup kreatif, suka belajar dari pengalaman, dan selalu berusaha ngasih hasil terbaik dari apa yang saya kerjakan.",
                  style: bodyStyle,
                ),
              ),

              // HISTORY
              buildSection(
                "History",
                Text(
                  "Perjalanan saya mulai sejak masuk SMK Wikrama Bogor. Di sini saya mulai belajar banyak hal baru, terutama tentang dunia pemrograman dan desain. Awalnya memang agak sulit, tapi lama-lama jadi terbiasa dan malah makin tertarik buat belajar lebih dalam. Dari situ, saya jadi lebih percaya diri dan termotivasi untuk terus berkembang dan meningkatkan kemampuan saya.",
                  style: bodyStyle,
                ),
              ),

              // SKILL
              buildSection(
                "Skill",
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start, //isi skillnya dibuat kebawah sama rata kiri
                  children: [
                    Text("• Basic Programming", style: bodyStyle),
                    const SizedBox(height: 6),
                    Text("• UI/UX Design", style: bodyStyle),
                    const SizedBox(height: 6),
                    Text("• Problem Solving", style: bodyStyle),
                    const SizedBox(height: 6),
                    Text("• Teamwork", style: bodyStyle),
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
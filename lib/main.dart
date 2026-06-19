import 'package:flutter/material.dart';
import 'Page2.dart';
import 'package:from_css_color/from_css_color.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    ));

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/estetik.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 10,
            color: const Color(0xFF3E2723),

            child: Container(
              width: 300,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // FOTO
                  const CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('images/alma.png'),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Almaqvirra Putri Rhamadani",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      color: fromCssColor('#DBCEA5'),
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

                  const SizedBox(height: 10),

                  
                  const Text(
                    "Vocational High School Student at SMK Wikrama Bogor",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 14,
                      color: Colors.white70,
                      height: 1.4,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6D4C41),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Page2(),
                        ),
                      );
                    },
                    child: const Text(
                      "See More",
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'stack_page.dart';
import 'textfield_page.dart';
import 'image_page.dart';
import 'container_page.dart';
import 'icon_button_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF8E2DE2),
                  Color(0xFFDA22FF),
                  Color(0xFFFFC1FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          Positioned(
            top: -50,
            right: -50,
            child: buildBubble(200, Colors.white.withOpacity(0.1)),
          ),
          Positioned(
            bottom: -70,
            left: -40,
            child: buildBubble(250, Colors.white.withOpacity(0.08)),
          ),
          Positioned(
            top: 150,
            left: -30,
            child: buildBubble(120, Colors.white.withOpacity(0.07)),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.music_note, color: Colors.white, size: 26),
                            SizedBox(width: 10),
                            Icon(Icons.star, color: Colors.white, size: 26),
                            SizedBox(width: 10),
                            Icon(Icons.favorite, color: Colors.white, size: 26),
                          ],
                        ),

                        SizedBox(height: 20),

                        Text(
                          "YourChoice",
                          style: GoogleFonts.yellowtail(
                            fontSize: 48,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: Colors.black26,
                                blurRadius: 15,
                                offset: Offset(3, 3),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Choose Your Favorite Music & Star",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),

                        SizedBox(height: 30),

                        buildButton(context, Icons.star, "Highlight", StackPage()),
                        SizedBox(height: 15),

                        buildButton(context, Icons.music_note, "Input Lagu Favorit", TextFieldPage()),
                        SizedBox(height: 15),

                        buildButton(context, Icons.image, "Gallery Artis", ImagePage()),
                        SizedBox(height: 15),

                        buildButton(context, Icons.thumb_up, "Vote Artis", IconButtonPage()),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(BuildContext context, IconData icon, String text, Widget page) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.65,
      child: ElevatedButton.icon(
        icon: Icon(icon, size: 20),
        label: Text(
          text,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.25),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 14),
          elevation: 8,
          shadowColor: Colors.black38,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }

  Widget buildBubble(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

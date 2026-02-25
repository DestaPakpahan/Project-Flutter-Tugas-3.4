import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'container_page.dart';

class IconButtonPage extends StatefulWidget {
  @override
  _IconButtonPageState createState() => _IconButtonPageState();
}

class _IconButtonPageState extends State<IconButtonPage> {

  bool isVoted = false;
  String selectedArtist = "BTS";

  final Map<String, String> artistImages = {
    "BTS": "assets/bts.jpg",
    "Cortis": "assets/cortis.webp",
    "One Direction": "assets/onedirection.jpg",
    "Oasis": "assets/oasis.jpg",
    "Ed Sheeran": "assets/edsheeran.jpg",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Vote Artis Favorit",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFDA22FF),
                  Color(0xFF9733EE),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 25,
                          offset: Offset(0, 15),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: DropdownButton<String>(
                            value: selectedArtist,
                            dropdownColor: Colors.black87,
                            icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                            underline: SizedBox(),
                            style: TextStyle(color: Colors.white),
                            isExpanded: true,
                            items: artistImages.keys.map((artist) {
                              return DropdownMenuItem(
                                value: artist,
                                child: Text(
                                  artist,
                                  style: GoogleFonts.poppins(color: Colors.white),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedArtist = value!;
                                isVoted = false;
                              });
                            },
                          ),
                        ),

                        SizedBox(height: 25),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            artistImages[selectedArtist]!,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ),

                        SizedBox(height: 25),

                        Text(
                          isVoted
                              ? "Terima kasih sudah vote!"
                              : "Dukung $selectedArtist",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 30),

                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            backgroundColor: isVoted
                                ? Colors.green
                                : Colors.deepPurpleAccent,
                          ),
                          onPressed: () {

                            setState(() {
                              isVoted = true;
                            });

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ContainerPage(
                                  artistName: selectedArtist,
                                  artistImage: artistImages[selectedArtist]!,
                                ),
                              ),
                            );
                          },
                          icon: Icon(
                            isVoted ? Icons.check_circle : Icons.thumb_up,
                            color: Colors.white,
                          ),
                          label: Text(
                            isVoted ? "Sudah Vote" : "Vote Sekarang",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),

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
}

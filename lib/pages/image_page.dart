import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ImagePage extends StatefulWidget {
  @override
  _ImagePageState createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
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
          "Gallery Artis",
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
                  Color(0xFF0F2027),
                  Color(0xFF203A43),
                  Color(0xFF2C5364),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                child: Column(
                  children: [

                    Text(
                      "Choose Your Favorite Artist",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 25),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: DropdownButton<String>(
                        value: selectedArtist,
                        dropdownColor: Colors.black87,
                        icon:
                            Icon(Icons.arrow_drop_down, color: Colors.white),
                        underline: SizedBox(),
                        style: TextStyle(color: Colors.white),
                        isExpanded: true,
                        items: artistImages.keys.map((artist) {
                          return DropdownMenuItem(
                            value: artist,
                            child: Text(
                              artist,
                              style: GoogleFonts.poppins(
                                  color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedArtist = value!;
                          });
                        },
                      ),
                    ),

                    SizedBox(height: 40),

                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 500),
                      child: IntrinsicWidth(
                        key: ValueKey(selectedArtist),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5),
                                blurRadius: 25,
                                offset: Offset(0, 15),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                Image.asset(
                                  artistImages[selectedArtist]!,
                                  fit: BoxFit.contain,
                                ),

                                Container(
                                  width: double.infinity,
                                  padding:
                                      EdgeInsets.symmetric(vertical: 18),
                                  color: Colors.black.withOpacity(0.85),
                                  child: Text(
                                    selectedArtist,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.yellowtail(
                                      fontSize: 34,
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

                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

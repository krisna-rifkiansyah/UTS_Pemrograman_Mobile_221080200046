import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'providers/cart_model.dart';
import 'providers/favorites_model.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartModel()),
        ChangeNotifierProvider(create: (context) => FavoritesModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      theme: ThemeData(
        // Skema warna yang lebih kaya dan modern
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal, // Warna dasar
          primary: Colors.teal,
          onPrimary: Colors.white,
          secondary: Colors.amber,
          onSecondary: Colors.black,
          surface: Colors.white,
          onSurface: Colors.black87,
          background: Colors.grey[50], // Background aplikasi yang lebih terang
          onBackground: Colors.black87,
        ),
        useMaterial3: true,
        // Tipografi yang lebih menarik dengan Google Fonts
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme.copyWith(
            displayLarge: GoogleFonts.montserrat(fontSize: 57, fontWeight: FontWeight.bold),
            displayMedium: GoogleFonts.montserrat(fontSize: 45, fontWeight: FontWeight.bold),
            displaySmall: GoogleFonts.montserrat(fontSize: 36, fontWeight: FontWeight.bold),
            headlineLarge: GoogleFonts.montserrat(fontSize: 32, fontWeight: FontWeight.bold),
            headlineMedium: GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.bold),
            headlineSmall: GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.bold),
            titleLarge: GoogleFonts.lato(fontSize: 22, fontWeight: FontWeight.bold),
            titleMedium: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.w600),
            titleSmall: GoogleFonts.lato(fontSize: 14, fontWeight: FontWeight.w500),
            bodyLarge: GoogleFonts.lato(fontSize: 16),
            bodyMedium: GoogleFonts.lato(fontSize: 14),
            bodySmall: GoogleFonts.lato(fontSize: 12),
            labelLarge: GoogleFonts.lato(fontSize: 14, fontWeight: FontWeight.bold),
            labelMedium: GoogleFonts.lato(fontSize: 12),
            labelSmall: GoogleFonts.lato(fontSize: 10),
          ),
        ),
        // Gaya Card yang diperbarui
        cardTheme: CardThemeData(
          elevation: 5.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.all(8.0), // Margin default untuk semua card
        ),
        // Gaya AppBar
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent, // Transparan agar bisa pakai gradient di body
          foregroundColor: Colors.black87,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
        // Gaya ElevatedButton
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            textStyle: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        // Gaya BottomNavigationBar
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey[600],
          backgroundColor: Colors.white,
          elevation: 10,
          type: BottomNavigationBarType.fixed, // Memastikan tidak ada pergeseran
          selectedLabelStyle: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: GoogleFonts.lato(fontSize: 12),
        ),
      ),
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
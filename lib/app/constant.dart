// lib/app/constants.dart

class AppConstants {
  // App Info
  static const String appName = 'SmartTravel';
  static const String appTagline = 'Voyagez. Découvrez. Vivez.';
  static const String appVersion = '1.0.0';

  // Splash duration (in seconds)
  static const int splashDuration = 4;

  // Routes
  static const String splashRoute = '/';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/home';

  // Budget Enums Labels
  static const List<String> budgetLabels = ['Économique', 'Moyen', 'Élevé'];

  // TypeVoyage Labels
  static const List<String> typeVoyageLabels = ['Solo', 'Couple', 'Famille', 'Amis'];

  // DureeSejour Labels
  static const List<String> dureeSejour = ['Court', 'Moyen', 'Long'];

  // CategorieInteret Labels
  static const List<String> categorieInteret = [
    'Culture',
    'Nature',
    'Gastronomie',
    'Shopping',
    'Sport',
    'Aventure',
  ];
}
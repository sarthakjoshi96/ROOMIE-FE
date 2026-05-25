/// Image asset paths. Drop the real hero images into `assets/images/` using
/// these filenames. Screens fall back to a brand gradient when a file is
/// missing, so the app runs fine before assets are added.
abstract final class AppAssets {
  AppAssets._();

  /// Flip to `true` once the hero images below actually exist in
  /// `assets/images/`. While `false`, screens render the brand gradient and
  /// no image fetch is attempted — avoids Flutter Web 404 console noise.
  static const bool useHeroImages = false;

  static const String _images = 'assets/images';

  static const String welcomeHero = '$_images/welcome_hero.jpg';
  static const String splashHero = '$_images/splash_hero.jpg';
  static const String introStays = '$_images/intro_stays.jpg';
  static const String introCelebrations = '$_images/intro_celebrations.jpg';
  static const String introTrusted = '$_images/intro_trusted.jpg';
}

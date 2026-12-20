class AppConstants {
  //app
  static const debug = bool.fromEnvironment('DEBUG_MODE', defaultValue: false);
  static const name = 'Transcript';
  static const schoolName = 'Instituto Superior Politecnico Lusíada de Benguela';
  static const version = '1.2';
  static const copyrith = 'Copyright © 2024 GV. All Rights Reserved.';
  static const dev = 'GV';
  static const suporteContacto = '+244943962996';
  static const suporteEmail = 'gabriel.vieira24@outlook.com';
  static const suporteLink = 'https://github.com/gabrielgits';

  // firebase
  static const firebaseRegion = 'europe-west1';
  static const useEmulators = bool.fromEnvironment('USE_EMULATORS');

  /// Number of closed tests shown on the home report.
  static const lastTestesLimit = 3;
}

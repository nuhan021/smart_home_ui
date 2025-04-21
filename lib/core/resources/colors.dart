import 'dart:ui';

class Colours {
  const Colours._();

  // Primary and Secondary Colors
  static const primaryColor = Color(0xFF007AFF); // Smart Home Blue
  static const accentColor = Color(0xFF34C759); // Automation Green
  // Background Colors
  static const backgroundLight = Color(0xFFF5F5F7); // Soft Light Gray
  static const backgroundDark = Color.fromARGB(100, 32, 42, 54); // Deep Dark Mode

  // Gradient Colors
  static const backgroundGradient = [
    Color(0xFF007AFF), // Connected Blue
    Color(0xFF34C759), // Smart Green
    Color(0xFFF5F5F7), // Neutral Light
  ];
  // 24,26,46
  // Deviice Category Colors
  static const lightingControl = Color(0xFFFFD60A); // Bright Yellow for Lights
  static const coolingControl = Color(0xFF00C6FF); // Cool Blue for Fans/AC
  static const entertainmentControl = Color(0xFFAF52DE); // Purple for Media Devices
  static const securityControl = Color(0xFFFF3B30); // Red for Security Alerts
  static const applianceControl = Color(0xFF5E5CE6); // Blue for Home Appliances
  static const energyMonitor = Color(0xFF34C759); // Green for Energy Efficiency


  // UI & Text Colors
  static const textNeutral = Color(0xFF4E4E4F); // Subtle Gray Text
  static const textGrey = Color.fromARGB(150, 117, 117, 117);
  static const statusSuccess = Color(0xFF34C759); // Green (Active/Success)
  static const statusError = Color(0xFFFF3B30); // Red (Error/Warning)
  static const statusWarning = Color(0xFFFFD60A); // Yellow (Caution)
  static const buttonDisabled = Color(0xFFBEBEC3); // Light Gray (Disabled Elements)


}
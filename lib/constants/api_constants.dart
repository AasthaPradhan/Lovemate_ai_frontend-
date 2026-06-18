class ApiConstants {
  // Auth Endpoints
  static const String register = "http://192.168.1.13:5000/api/auth/register";
  static const String verifyOtp = "http://192.168.1.13:5000/api/auth/verify-otp";
  static const String login = "http://192.168.1.13:5000/api/auth/login";
  static const String resendOtp = "http://192.168.1.13:5000/api/auth/resend-otp";

  // Onboarding Endpoints
  static const String completeOnboarding = "http://192.168.1.13:5000/api/onboarding/complete";
  static const String getReport = "http://192.168.1.13:5000/api/onboarding/report";
}

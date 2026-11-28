class ApiConstants {
  ApiConstants._();

  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta';

  static const String geminiModel = 'gemini-3.1-flash-lite';

  static String geminiGenerateContent(String model) =>
      '/models/$model:generateContent';
}

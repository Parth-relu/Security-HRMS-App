import 'dart:developer';

class AppSettings {
  //  >>>>>> Debug Variable <<<<<<
  static showLog(String text) => true == true ? log(text) : null;

  static String androidClientId='YOUR_ANDROID_CLIENT_ID_HERE';
  static String webClientSecret='YOUR_WEB_CLIENT_SECRET_HERE';
  static String webClientId='YOUR_WEB_CLIENT_ID_HERE';
}

import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'GOOGLE_ANDROID_CLIENT_ID', obfuscate: true)
  static final String androidClientId = _Env.androidClientId;

  @EnviedField(varName: 'GOOGLE_IOS_CLIENT_ID', obfuscate: true)
  static final String iosClientId = _Env.iosClientId;

  @EnviedField(varName: 'GOOGLE_WEB_CLIENT_ID', obfuscate: true)
  static final String webClientId = _Env.webClientId;

  @EnviedField(varName: 'API_KEY_GOLD', obfuscate: true)
  static final String apiKeyGold = _Env.apiKeyGold;

  // Firebase Android
  @EnviedField(varName: 'FIREBASE_ANDROID_API_KEY', obfuscate: true)
  static final String firebaseAndroidApiKey = _Env.firebaseAndroidApiKey;

  @EnviedField(varName: 'FIREBASE_ANDROID_APP_ID', obfuscate: true)
  static final String firebaseAndroidAppId = _Env.firebaseAndroidAppId;

  // Firebase IOS
  @EnviedField(varName: 'FIREBASE_IOS_API_KEY', obfuscate: true)
  static final String firebaseIosApiKey = _Env.firebaseIosApiKey;

  @EnviedField(varName: 'FIREBASE_IOS_APP_ID', obfuscate: true)
  static final String firebaseIosAppId = _Env.firebaseIosAppId;

  @EnviedField(varName: 'FIREBASE_IOS_BUNDLE_ID', obfuscate: true)
  static final String firebaseIosBundleId = _Env.firebaseIosBundleId;

  // Currency API
  @EnviedField(varName: 'CURRENCY_API_KEY', obfuscate: true)
  static final String currencyApiKey = _Env.currencyApiKey;

  // Generic/Legacy mappings to keep compatibility if any
  static String get firebaseApiKey => firebaseAndroidApiKey;
  static String get firebaseAppId => firebaseAndroidAppId;
  static String get currencyApikeyy => currencyApiKey;
}

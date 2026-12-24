import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GoldKu'**
  String get appTitle;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get hello;

  /// No description provided for @currentGoldPrice.
  ///
  /// In en, this message translates to:
  /// **'Current Gold Price'**
  String get currentGoldPrice;

  /// No description provided for @priceTrend.
  ///
  /// In en, this message translates to:
  /// **'Price Trend'**
  String get priceTrend;

  /// No description provided for @investmentValue.
  ///
  /// In en, this message translates to:
  /// **'Current Investment Value'**
  String get investmentValue;

  /// No description provided for @totalGold.
  ///
  /// In en, this message translates to:
  /// **'Total Gold'**
  String get totalGold;

  /// No description provided for @profit.
  ///
  /// In en, this message translates to:
  /// **'Profit/Loss'**
  String get profit;

  /// No description provided for @avgBuyPrice.
  ///
  /// In en, this message translates to:
  /// **'Avg Buy Price'**
  String get avgBuyPrice;

  /// No description provided for @portfolioPerformance.
  ///
  /// In en, this message translates to:
  /// **'Portfolio Performance'**
  String get portfolioPerformance;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @buyGold.
  ///
  /// In en, this message translates to:
  /// **'Buy Gold'**
  String get buyGold;

  /// No description provided for @sellGold.
  ///
  /// In en, this message translates to:
  /// **'Sell Gold'**
  String get sellGold;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get navPortfolio;

  /// No description provided for @navBuyGold.
  ///
  /// In en, this message translates to:
  /// **'Buy Gold'**
  String get navBuyGold;

  /// No description provided for @navEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get navEducation;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get greeting;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Investor'**
  String get welcomeUser;

  /// No description provided for @totalAssets.
  ///
  /// In en, this message translates to:
  /// **'Your Total Assets'**
  String get totalAssets;

  /// No description provided for @totalGoldWeight.
  ///
  /// In en, this message translates to:
  /// **'Total Gold Weight'**
  String get totalGoldWeight;

  /// No description provided for @todayProfit.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Profit'**
  String get todayProfit;

  /// No description provided for @filter7D.
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get filter7D;

  /// No description provided for @filter1M.
  ///
  /// In en, this message translates to:
  /// **'1 Month'**
  String get filter1M;

  /// No description provided for @filter3M.
  ///
  /// In en, this message translates to:
  /// **'3 Months'**
  String get filter3M;

  /// No description provided for @filter1Y.
  ///
  /// In en, this message translates to:
  /// **'1 Year'**
  String get filter1Y;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @chartTitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio Performance'**
  String get chartTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Future Gold Investment'**
  String get splashTagline;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Easy Gold Investment'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Desc.
  ///
  /// In en, this message translates to:
  /// **'Start investing in gold easily and safely directly from your hand.'**
  String get onboarding1Desc;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Guaranteed Security'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Desc.
  ///
  /// In en, this message translates to:
  /// **'Safe and trusted transactions with a high-level security system.'**
  String get onboarding2Desc;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Real-time Chart Monitoring'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Desc.
  ///
  /// In en, this message translates to:
  /// **'Monitor gold price movements in real-time and achieve maximum profit.'**
  String get onboarding3Desc;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Investing in gold is easier, safer, and more trusted with GoldKu.'**
  String get loginTagline;

  /// No description provided for @phonePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phonePlaceholder;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @orLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or login with'**
  String get orLoginWith;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get registerNow;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create New Account'**
  String get createAccount;

  /// No description provided for @registerTagline.
  ///
  /// In en, this message translates to:
  /// **'Complete your personal data to start gold investment.'**
  String get registerTagline;

  /// No description provided for @fullNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Full Name (as per ID)'**
  String get fullNamePlaceholder;

  /// No description provided for @continueVerification.
  ///
  /// In en, this message translates to:
  /// **'Continue Verification'**
  String get continueVerification;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @loginNow.
  ///
  /// In en, this message translates to:
  /// **'Login Now'**
  String get loginNow;

  /// No description provided for @faceVerification.
  ///
  /// In en, this message translates to:
  /// **'Face Verification'**
  String get faceVerification;

  /// No description provided for @faceVerificationDesc.
  ///
  /// In en, this message translates to:
  /// **'Position your face inside the circle area and ensure sufficient lighting.'**
  String get faceVerificationDesc;

  /// No description provided for @verifying.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get verifying;

  /// No description provided for @analyzingFace.
  ///
  /// In en, this message translates to:
  /// **'Analyzing Face...'**
  String get analyzingFace;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @otpDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we have sent to'**
  String get otpDesc;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend Code in'**
  String get resendCodeIn;

  /// No description provided for @dontReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive code?'**
  String get dontReceiveCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenter;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @biometric.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication'**
  String get biometric;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInfo;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @myPortfolio.
  ///
  /// In en, this message translates to:
  /// **'My Portfolio'**
  String get myPortfolio;

  /// No description provided for @totalAssetValue.
  ///
  /// In en, this message translates to:
  /// **'TOTAL ASSET VALUE'**
  String get totalAssetValue;

  /// No description provided for @physicalGold.
  ///
  /// In en, this message translates to:
  /// **'Physical Gold'**
  String get physicalGold;

  /// No description provided for @cashBalance.
  ///
  /// In en, this message translates to:
  /// **'Cash Balance'**
  String get cashBalance;

  /// No description provided for @ownershipDetail.
  ///
  /// In en, this message translates to:
  /// **'Ownership Detail'**
  String get ownershipDetail;

  /// No description provided for @totalGrammage.
  ///
  /// In en, this message translates to:
  /// **'Total Grams'**
  String get totalGrammage;

  /// No description provided for @avgBuyRate.
  ///
  /// In en, this message translates to:
  /// **'Avg Buy Rate'**
  String get avgBuyRate;

  /// No description provided for @potentialProfit.
  ///
  /// In en, this message translates to:
  /// **'Potential Profit'**
  String get potentialProfit;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistory;

  /// No description provided for @viewAllTransactions.
  ///
  /// In en, this message translates to:
  /// **'View All Transactions'**
  String get viewAllTransactions;

  /// No description provided for @aiRecommendation.
  ///
  /// In en, this message translates to:
  /// **'AI Recommendation'**
  String get aiRecommendation;

  /// No description provided for @aiAnalysis.
  ///
  /// In en, this message translates to:
  /// **'AI Analysis'**
  String get aiAnalysis;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'An Error Occurred'**
  String get errorTitle;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get errorLoadingData;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions here yet.'**
  String get noTransactions;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get live;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Amount'**
  String get enterAmount;

  /// No description provided for @confirmPurchase.
  ///
  /// In en, this message translates to:
  /// **'Confirm Purchase'**
  String get confirmPurchase;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service Fee'**
  String get serviceFee;

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @indonesian.
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get indonesian;

  /// No description provided for @buyGoldCurrentPrice.
  ///
  /// In en, this message translates to:
  /// **'CURRENT BUY PRICE'**
  String get buyGoldCurrentPrice;

  /// No description provided for @buyGoldPriceUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update: {time} WIB'**
  String buyGoldPriceUpdate(Object time);

  /// No description provided for @inRupiah.
  ///
  /// In en, this message translates to:
  /// **'In Rupiah'**
  String get inRupiah;

  /// No description provided for @inGram.
  ///
  /// In en, this message translates to:
  /// **'In Gram'**
  String get inGram;

  /// No description provided for @howMuchToBuy.
  ///
  /// In en, this message translates to:
  /// **'HOW MUCH TO BUY?'**
  String get howMuchToBuy;

  /// No description provided for @equivalentTo.
  ///
  /// In en, this message translates to:
  /// **'Equivalent to {amount} grams'**
  String equivalentTo(Object amount);

  /// No description provided for @equivalentInRupiah.
  ///
  /// In en, this message translates to:
  /// **'Equivalent to {amount}'**
  String equivalentInRupiah(Object amount);

  /// No description provided for @payUsing.
  ///
  /// In en, this message translates to:
  /// **'Pay Using'**
  String get payUsing;

  /// No description provided for @goldPurchase.
  ///
  /// In en, this message translates to:
  /// **'Gold Purchase ({amount} gr)'**
  String goldPurchase(Object amount);

  /// No description provided for @adminFee.
  ///
  /// In en, this message translates to:
  /// **'Admin Fee'**
  String get adminFee;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @totalBill.
  ///
  /// In en, this message translates to:
  /// **'Total Bill'**
  String get totalBill;

  /// No description provided for @buyGoldNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Gold Now'**
  String get buyGoldNow;

  /// No description provided for @buyGoldTerms.
  ///
  /// In en, this message translates to:
  /// **'By buying, you agree to GoldKu Terms & Conditions. Prices may change at any time.'**
  String get buyGoldTerms;

  /// No description provided for @buyChart.
  ///
  /// In en, this message translates to:
  /// **'Buy Price Chart'**
  String get buyChart;

  /// No description provided for @sellChart.
  ///
  /// In en, this message translates to:
  /// **'Sell Price Chart'**
  String get sellChart;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanTitle;

  /// No description provided for @scanInstruction.
  ///
  /// In en, this message translates to:
  /// **'Align QR Code within frame'**
  String get scanInstruction;

  /// No description provided for @simulateScan.
  ///
  /// In en, this message translates to:
  /// **'Simulate Scan'**
  String get simulateScan;

  /// No description provided for @sellGoldNow.
  ///
  /// In en, this message translates to:
  /// **'Sell Gold Now'**
  String get sellGoldNow;

  /// No description provided for @disbursementTo.
  ///
  /// In en, this message translates to:
  /// **'Disbursement To'**
  String get disbursementTo;

  /// No description provided for @balanceInstant.
  ///
  /// In en, this message translates to:
  /// **'Cash Balance (Instant)'**
  String get balanceInstant;

  /// No description provided for @bankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get bankAccount;

  /// No description provided for @chooseDisbursement.
  ///
  /// In en, this message translates to:
  /// **'Choose Disbursement'**
  String get chooseDisbursement;

  /// No description provided for @goldSale.
  ///
  /// In en, this message translates to:
  /// **'Gold Sale ({amount} gr)'**
  String goldSale(Object amount);

  /// No description provided for @totalReceipt.
  ///
  /// In en, this message translates to:
  /// **'Total Receipt'**
  String get totalReceipt;

  /// No description provided for @scanSuccess.
  ///
  /// In en, this message translates to:
  /// **'QR Code Detected: {code}'**
  String scanSuccess(Object code);

  /// No description provided for @scanFeatureInit.
  ///
  /// In en, this message translates to:
  /// **'Scanning Feature Initiated'**
  String get scanFeatureInit;

  /// No description provided for @inCurrency.
  ///
  /// In en, this message translates to:
  /// **'In {currency}'**
  String inCurrency(Object currency);

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @enterBio.
  ///
  /// In en, this message translates to:
  /// **'Enter your bio'**
  String get enterBio;

  /// No description provided for @securityManagement.
  ///
  /// In en, this message translates to:
  /// **'Security Management'**
  String get securityManagement;

  /// No description provided for @twoFactorAuth.
  ///
  /// In en, this message translates to:
  /// **'Two-Factor Authentication'**
  String get twoFactorAuth;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @devices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get devices;

  /// No description provided for @currentDevice.
  ///
  /// In en, this message translates to:
  /// **'Current Device'**
  String get currentDevice;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @notificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get notificationPreferences;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @emailNotifications.
  ///
  /// In en, this message translates to:
  /// **'Email Notifications'**
  String get emailNotifications;

  /// No description provided for @smsNotifications.
  ///
  /// In en, this message translates to:
  /// **'SMS Notifications'**
  String get smsNotifications;

  /// No description provided for @activityAlerts.
  ///
  /// In en, this message translates to:
  /// **'Activity Alerts'**
  String get activityAlerts;

  /// No description provided for @transactionStatus.
  ///
  /// In en, this message translates to:
  /// **'Transaction Status'**
  String get transactionStatus;

  /// No description provided for @priceAlerts.
  ///
  /// In en, this message translates to:
  /// **'Price Alerts'**
  String get priceAlerts;

  /// No description provided for @howCanWeHelp.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelp;

  /// No description provided for @helpCenterDesc.
  ///
  /// In en, this message translates to:
  /// **'Search for topics or contact our support team directly.'**
  String get helpCenterDesc;

  /// No description provided for @popularTopics.
  ///
  /// In en, this message translates to:
  /// **'Popular Topics'**
  String get popularTopics;

  /// No description provided for @howToBuyGold.
  ///
  /// In en, this message translates to:
  /// **'How to buy gold?'**
  String get howToBuyGold;

  /// No description provided for @forgotPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password reset link has been sent to your email.'**
  String get forgotPasswordSuccess;

  /// No description provided for @forgotPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Failed to send reset link. Please check your email or try again.'**
  String get forgotPasswordError;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot my password'**
  String get forgotPassword;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods'**
  String get paymentMethods;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @liveChat.
  ///
  /// In en, this message translates to:
  /// **'Live Chat'**
  String get liveChat;

  /// No description provided for @emailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email Support'**
  String get emailSupport;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @aboutUsDesc.
  ///
  /// In en, this message translates to:
  /// **'GoldKu is a leading digital gold investment platform designed to make gold ownership accessible to everyone. Our mission is to provide a safe, transparent, and easy-to-use platform for building long-term wealth through gold.'**
  String get aboutUsDesc;

  /// No description provided for @regulatedByBappebti.
  ///
  /// In en, this message translates to:
  /// **'Regulated by BAPPEBTI'**
  String get regulatedByBappebti;

  /// No description provided for @realtimeMonitoring.
  ///
  /// In en, this message translates to:
  /// **'24/7 Real-time Monitoring'**
  String get realtimeMonitoring;

  /// No description provided for @safeFastTransactions.
  ///
  /// In en, this message translates to:
  /// **'Safe & Fast Transactions'**
  String get safeFastTransactions;

  /// No description provided for @allRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'© 2026 GoldKu. All rights reserved.'**
  String get allRightsReserved;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @enterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get enterValidAmount;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get invalidPhone;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters'**
  String get nameTooShort;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @chooseFromFile.
  ///
  /// In en, this message translates to:
  /// **'Choose from Files'**
  String get chooseFromFile;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get removePhoto;

  /// No description provided for @searchHistory.
  ///
  /// In en, this message translates to:
  /// **'Search transaction history...'**
  String get searchHistory;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @lastWeek.
  ///
  /// In en, this message translates to:
  /// **'1 Week Ago'**
  String get lastWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'1 Month Ago'**
  String get lastMonth;

  /// No description provided for @older.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get older;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'Top Up'**
  String get topUp;

  /// No description provided for @withdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get withdrawal;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @historyBuyGold.
  ///
  /// In en, this message translates to:
  /// **'Buy Gold'**
  String get historyBuyGold;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @historySellGold.
  ///
  /// In en, this message translates to:
  /// **'Sell Gold'**
  String get historySellGold;

  /// No description provided for @historyTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top Up Balance'**
  String get historyTopUp;

  /// No description provided for @historyWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get historyWithdrawal;

  /// No description provided for @historyTransferIn.
  ///
  /// In en, this message translates to:
  /// **'Transfer In'**
  String get historyTransferIn;

  /// No description provided for @historyTransferOut.
  ///
  /// In en, this message translates to:
  /// **'Transfer Out'**
  String get historyTransferOut;

  /// No description provided for @selectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Select Date Range'**
  String get selectDateRange;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @accountBalance.
  ///
  /// In en, this message translates to:
  /// **'Account Balance'**
  String get accountBalance;

  /// No description provided for @eWallet.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Pay'**
  String get eWallet;

  /// No description provided for @selectCardTheme.
  ///
  /// In en, this message translates to:
  /// **'Select Card Theme'**
  String get selectCardTheme;

  /// No description provided for @cardTheme.
  ///
  /// In en, this message translates to:
  /// **'Card Theme'**
  String get cardTheme;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark Premium'**
  String get themeDark;

  /// No description provided for @themeGold.
  ///
  /// In en, this message translates to:
  /// **'Gold Glow'**
  String get themeGold;

  /// No description provided for @themeBlue.
  ///
  /// In en, this message translates to:
  /// **'Deep Blue'**
  String get themeBlue;

  /// No description provided for @themeMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get themeMidnight;

  /// No description provided for @topUpBalance.
  ///
  /// In en, this message translates to:
  /// **'Top Up Balance'**
  String get topUpBalance;

  /// No description provided for @withdrawBalance.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Balance'**
  String get withdrawBalance;

  /// No description provided for @transfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transfer;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @walletHistory.
  ///
  /// In en, this message translates to:
  /// **'Wallet History'**
  String get walletHistory;

  /// No description provided for @scanPay.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay'**
  String get scanPay;

  /// No description provided for @scanPayTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay'**
  String get scanPayTitle;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Select Payment Method'**
  String get selectPaymentMethod;

  /// No description provided for @confirmSelection.
  ///
  /// In en, this message translates to:
  /// **'Confirm Selection'**
  String get confirmSelection;

  /// No description provided for @quickSelect.
  ///
  /// In en, this message translates to:
  /// **'Quick Select'**
  String get quickSelect;

  /// No description provided for @destinationAccount.
  ///
  /// In en, this message translates to:
  /// **'Destination Account Number'**
  String get destinationAccount;

  /// No description provided for @destinationUser.
  ///
  /// In en, this message translates to:
  /// **'Destination Phone/User ID'**
  String get destinationUser;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Balance'**
  String get insufficientBalance;

  /// No description provided for @minAmountError.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount is {amount}'**
  String minAmountError(Object amount);

  /// No description provided for @bankTransferType.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer (Virtual Account)'**
  String get bankTransferType;

  /// No description provided for @eWalletType.
  ///
  /// In en, this message translates to:
  /// **'E-Wallet'**
  String get eWalletType;

  /// No description provided for @retailType.
  ///
  /// In en, this message translates to:
  /// **'Retail / Minimarket'**
  String get retailType;

  /// No description provided for @qrisType.
  ///
  /// In en, this message translates to:
  /// **'QRIS'**
  String get qrisType;

  /// No description provided for @balanceAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available Balance: {amount}'**
  String balanceAvailable(Object amount);

  /// No description provided for @transactionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transaction Successful!'**
  String get transactionSuccess;

  /// No description provided for @transactionSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Your transaction has been processed successfully.'**
  String get transactionSuccessDesc;

  /// No description provided for @confirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get confirmTitle;

  /// No description provided for @confirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to proceed?'**
  String get confirmBody;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @paymentMethodNotSelected.
  ///
  /// In en, this message translates to:
  /// **'Please select a payment method'**
  String get paymentMethodNotSelected;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid Amount'**
  String get invalidAmount;

  /// No description provided for @tapToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tapToSelect;

  /// No description provided for @educationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search investment topics...'**
  String get educationSearchHint;

  /// No description provided for @trendingNow.
  ///
  /// In en, this message translates to:
  /// **'Trending Now'**
  String get trendingNow;

  /// No description provided for @trendingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Latest investment insights'**
  String get trendingSubtitle;

  /// No description provided for @startLearning.
  ///
  /// In en, this message translates to:
  /// **'Start Learning'**
  String get startLearning;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get recommended;

  /// No description provided for @readingTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} mins read'**
  String readingTime(Object minutes);

  /// No description provided for @readersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} readers'**
  String readersCount(Object count);

  /// No description provided for @shareArticle.
  ///
  /// In en, this message translates to:
  /// **'Share Article'**
  String get shareArticle;

  /// No description provided for @basics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get basics;

  /// No description provided for @analysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get analysis;

  /// No description provided for @strategies.
  ///
  /// In en, this message translates to:
  /// **'Strategies'**
  String get strategies;

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @latestArticles.
  ///
  /// In en, this message translates to:
  /// **'Latest Articles'**
  String get latestArticles;

  /// No description provided for @noArticlesFound.
  ///
  /// In en, this message translates to:
  /// **'No articles found in this category'**
  String get noArticlesFound;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @withdrawAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Amount'**
  String get withdrawAmountLabel;

  /// No description provided for @bankDestinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Destination'**
  String get bankDestinationLabel;

  /// No description provided for @changeLabel.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeLabel;

  /// No description provided for @withdrawNowButton.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Now'**
  String get withdrawNowButton;

  /// No description provided for @noVerifiedAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Verified Bank Accounts'**
  String get noVerifiedAccountsTitle;

  /// No description provided for @mustAddAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'You must add and verify a bank account before you can withdraw balance.'**
  String get mustAddAccountDesc;

  /// No description provided for @addAccountNowButton.
  ///
  /// In en, this message translates to:
  /// **'Add Account Now'**
  String get addAccountNowButton;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED'**
  String get verifiedBadge;

  /// No description provided for @processingBadge.
  ///
  /// In en, this message translates to:
  /// **'PROCESSING'**
  String get processingBadge;

  /// No description provided for @pendingBadge.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get pendingBadge;

  /// No description provided for @manageAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Management'**
  String get manageAccountsTitle;

  /// No description provided for @registeredAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Registered Accounts'**
  String get registeredAccountsTitle;

  /// No description provided for @addNewAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Account'**
  String get addNewAccountTitle;

  /// No description provided for @bankNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bankNameLabel;

  /// No description provided for @accountNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumberLabel;

  /// No description provided for @ownerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Owner Name'**
  String get ownerNameLabel;

  /// No description provided for @saveAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Save Account'**
  String get saveAccountButton;

  /// No description provided for @verificationRequestedMsg.
  ///
  /// In en, this message translates to:
  /// **'Account added successfully and is being verified.'**
  String get verificationRequestedMsg;

  /// No description provided for @selectVerifiedBankError.
  ///
  /// In en, this message translates to:
  /// **'Please select a verified bank account.'**
  String get selectVerifiedBankError;

  /// No description provided for @confirmWithdrawMsg.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to withdraw {amount} to the selected account?'**
  String confirmWithdrawMsg(Object amount);

  /// No description provided for @withdrawProcessMsg.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal is being processed'**
  String get withdrawProcessMsg;

  /// No description provided for @minWithdrawalAmountMsg.
  ///
  /// In en, this message translates to:
  /// **'Minimum withdrawal is {amount}'**
  String minWithdrawalAmountMsg(Object amount);

  /// No description provided for @insufficientBalanceMsg.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalanceMsg;

  /// No description provided for @selectPhotoSource.
  ///
  /// In en, this message translates to:
  /// **'Select profile photo source'**
  String get selectPhotoSource;

  /// No description provided for @profilePhotoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated successfully'**
  String get profilePhotoUpdated;

  /// No description provided for @profilePhotoUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile photo'**
  String get profilePhotoUpdateFailed;

  /// No description provided for @profilePhotoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Profile photo removed'**
  String get profilePhotoRemoved;

  /// No description provided for @previewPhoto.
  ///
  /// In en, this message translates to:
  /// **'View Photo'**
  String get previewPhoto;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile'**
  String get profileUpdateFailed;

  /// No description provided for @profilePhotoSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Photo saved locally (Upload failed)'**
  String get profilePhotoSavedLocally;

  /// No description provided for @languageChanged.
  ///
  /// In en, this message translates to:
  /// **'Language changed successfully'**
  String get languageChanged;

  /// No description provided for @themeChanged.
  ///
  /// In en, this message translates to:
  /// **'Theme changed successfully'**
  String get themeChanged;

  /// No description provided for @cardThemeChanged.
  ///
  /// In en, this message translates to:
  /// **'Card theme updated'**
  String get cardThemeChanged;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo?'**
  String get confirmRemovePhoto;

  /// No description provided for @confirmRemovePhotoDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove your profile photo?'**
  String get confirmRemovePhotoDesc;

  /// No description provided for @confirmBiometric.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication'**
  String get confirmBiometric;

  /// No description provided for @confirmBiometricDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change your biometric settings?'**
  String get confirmBiometricDesc;

  /// No description provided for @biometricEnabled.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication enabled'**
  String get biometricEnabled;

  /// No description provided for @biometricDisabled.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication disabled'**
  String get biometricDisabled;

  /// No description provided for @settingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Settings updated successfully'**
  String get settingsUpdated;

  /// No description provided for @logoutSuccess.
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully'**
  String get logoutSuccess;

  /// No description provided for @biometricNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Biometrics not available on this device'**
  String get biometricNotSupported;

  /// No description provided for @twoFactorAuthEnabled.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication enabled'**
  String get twoFactorAuthEnabled;

  /// No description provided for @twoFactorAuthDisabled.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication disabled'**
  String get twoFactorAuthDisabled;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccess;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get enterNewPassword;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccounts.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAccounts;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.'**
  String get deleteAccountConfirm;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get accountDeleted;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @helpBuyGoldDesc.
  ///
  /// In en, this message translates to:
  /// **'Find out how to start your first gold investment in simple steps.'**
  String get helpBuyGoldDesc;

  /// No description provided for @helpForgotPassDesc.
  ///
  /// In en, this message translates to:
  /// **'Learn how to reset your password if you lose access to your account.'**
  String get helpForgotPassDesc;

  /// No description provided for @helpPaymentDesc.
  ///
  /// In en, this message translates to:
  /// **'Check available payment methods for buying and selling gold.'**
  String get helpPaymentDesc;

  /// No description provided for @liveChatSub.
  ///
  /// In en, this message translates to:
  /// **'Chat with our local support 24/7'**
  String get liveChatSub;

  /// No description provided for @emailSupportSub.
  ///
  /// In en, this message translates to:
  /// **'Typically responds within 1 business day'**
  String get emailSupportSub;

  /// No description provided for @helpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for help topics...'**
  String get helpSearchHint;

  /// No description provided for @shareArticleText.
  ///
  /// In en, this message translates to:
  /// **'Read this interesting article on GoldKu: {title}\n\n{description}\n\nDownload the GoldKu app now!'**
  String shareArticleText(Object description, Object title);

  /// No description provided for @downloadAppNow.
  ///
  /// In en, this message translates to:
  /// **'Download the GoldKu app now!'**
  String get downloadAppNow;

  /// No description provided for @verificationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Verification Successful'**
  String get verificationSuccessful;

  /// No description provided for @emailNotVerifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Email has not been verified yet. Please check your inbox.'**
  String get emailNotVerifiedYet;

  /// No description provided for @emailVerificationResent.
  ///
  /// In en, this message translates to:
  /// **'Verification email has been resent.'**
  String get emailVerificationResent;

  /// No description provided for @verifyYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Email'**
  String get verifyYourEmail;

  /// No description provided for @emailVerificationSentTo.
  ///
  /// In en, this message translates to:
  /// **'We have sent a verification link to\n{email}'**
  String emailVerificationSentTo(Object email);

  /// No description provided for @iHaveVerified.
  ///
  /// In en, this message translates to:
  /// **'I Have Verified'**
  String get iHaveVerified;

  /// No description provided for @resendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend Email'**
  String get resendEmail;

  /// No description provided for @sendingVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Sending verification email...'**
  String get sendingVerificationEmail;

  /// No description provided for @failedToSendVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Failed to send verification email: {error}'**
  String failedToSendVerificationEmail(Object error);

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address format.'**
  String get authInvalidEmail;

  /// No description provided for @authUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user account has been disabled.'**
  String get authUserDisabled;

  /// No description provided for @authUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No user found with this email.'**
  String get authUserNotFound;

  /// No description provided for @authWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get authWrongPassword;

  /// No description provided for @authEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email is already in use by another account.'**
  String get authEmailAlreadyInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak.'**
  String get authWeakPassword;

  /// No description provided for @authOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed.'**
  String get authOperationNotAllowed;

  /// No description provided for @authTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get authTooManyRequests;

  /// No description provided for @authNetworkRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get authNetworkRequestFailed;

  /// No description provided for @authInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP code.'**
  String get authInvalidVerificationCode;

  /// No description provided for @authInvalidVerificationId.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification ID.'**
  String get authInvalidVerificationId;

  /// No description provided for @authCredentialAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'This credential is already associated with a different user account.'**
  String get authCredentialAlreadyInUse;

  /// No description provided for @authUnknownError.
  ///
  /// In en, this message translates to:
  /// **'An unknown authentication error occurred: {error}'**
  String authUnknownError(Object error);

  /// No description provided for @portfolioTrend.
  ///
  /// In en, this message translates to:
  /// **'Portfolio Growth (30D)'**
  String get portfolioTrend;

  /// No description provided for @detailedPlAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Detailed P/L Analysis'**
  String get detailedPlAnalysis;

  /// No description provided for @unrealizedPl.
  ///
  /// In en, this message translates to:
  /// **'Unrealized P/L'**
  String get unrealizedPl;

  /// No description provided for @realizedProfit.
  ///
  /// In en, this message translates to:
  /// **'Realized Profit'**
  String get realizedProfit;

  /// No description provided for @breakEvenPoint.
  ///
  /// In en, this message translates to:
  /// **'Break-Even Point (BEP)'**
  String get breakEvenPoint;

  /// No description provided for @investmentGoals.
  ///
  /// In en, this message translates to:
  /// **'Investment Goals'**
  String get investmentGoals;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// No description provided for @noActiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'No active alerts'**
  String get noActiveAlerts;

  /// No description provided for @notifyPriceExceeds.
  ///
  /// In en, this message translates to:
  /// **'Notify when price exceeds'**
  String get notifyPriceExceeds;

  /// No description provided for @notifyPriceDrops.
  ///
  /// In en, this message translates to:
  /// **'Notify when price drops below'**
  String get notifyPriceDrops;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @exportReport.
  ///
  /// In en, this message translates to:
  /// **'Export Report'**
  String get exportReport;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Report exported successfully'**
  String get exportSuccess;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @estDate.
  ///
  /// In en, this message translates to:
  /// **'Est. date'**
  String get estDate;

  /// No description provided for @aboveBep.
  ///
  /// In en, this message translates to:
  /// **'Above BEP'**
  String get aboveBep;

  /// No description provided for @belowBep.
  ///
  /// In en, this message translates to:
  /// **'Below BEP'**
  String get belowBep;

  /// No description provided for @digitalGold.
  ///
  /// In en, this message translates to:
  /// **'Digital Gold'**
  String get digitalGold;

  /// No description provided for @goldCollector.
  ///
  /// In en, this message translates to:
  /// **'Gold Collector'**
  String get goldCollector;

  /// No description provided for @goldCollectorDesc.
  ///
  /// In en, this message translates to:
  /// **'Own more than 1 gram of gold'**
  String get goldCollectorDesc;

  /// No description provided for @patientSaver.
  ///
  /// In en, this message translates to:
  /// **'Patient Saver'**
  String get patientSaver;

  /// No description provided for @patientSaverDesc.
  ///
  /// In en, this message translates to:
  /// **'Invest for 3 consecutive months'**
  String get patientSaverDesc;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get last30Days;

  /// No description provided for @deleteGoal.
  ///
  /// In en, this message translates to:
  /// **'Delete Goal'**
  String get deleteGoal;

  /// No description provided for @deleteGoalConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this investment goal? This action cannot be undone.'**
  String get deleteGoalConfirm;

  /// No description provided for @goalDeleted.
  ///
  /// In en, this message translates to:
  /// **'Investment goal successfully deleted'**
  String get goalDeleted;

  /// No description provided for @goalAdded.
  ///
  /// In en, this message translates to:
  /// **'Investment goal successfully added!'**
  String get goalAdded;

  /// No description provided for @goalUpdated.
  ///
  /// In en, this message translates to:
  /// **'Investment goal successfully updated'**
  String get goalUpdated;

  /// No description provided for @addGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Goal'**
  String get addGoalTitle;

  /// No description provided for @editGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoalTitle;

  /// No description provided for @goalName.
  ///
  /// In en, this message translates to:
  /// **'Goal Name'**
  String get goalName;

  /// No description provided for @goalTargetGram.
  ///
  /// In en, this message translates to:
  /// **'Gold Target (Gram)'**
  String get goalTargetGram;

  /// No description provided for @goalDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get goalDescription;

  /// No description provided for @goalTargetDate.
  ///
  /// In en, this message translates to:
  /// **'Target Date (Yearly)'**
  String get goalTargetDate;

  /// No description provided for @saveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save Goal'**
  String get saveGoal;

  /// No description provided for @paymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful!'**
  String get paymentSuccessful;

  /// No description provided for @paymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment Pending'**
  String get paymentPending;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get paymentFailed;

  /// No description provided for @paymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment Cancelled'**
  String get paymentCancelled;

  /// No description provided for @goldPurchaseSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Thank you, your gold has been successfully added to your investment portfolio.'**
  String get goldPurchaseSuccessDescription;

  /// No description provided for @goldSellSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Your gold has been successfully sold. Funds will be transferred to your account.'**
  String get goldSellSuccessDescription;

  /// No description provided for @topUpSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Your balance has been successfully topped up and is ready to use.'**
  String get topUpSuccessDescription;

  /// No description provided for @withdrawalSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal request has been submitted. Funds will be transferred to your bank account.'**
  String get withdrawalSuccessDescription;

  /// No description provided for @transferSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Your transfer has been successfully sent to the recipient.'**
  String get transferSuccessDescription;

  /// No description provided for @paymentPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'Your payment is being processed. We will notify you once it\'s completed.'**
  String get paymentPendingDescription;

  /// No description provided for @paymentFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be processed. Please try again or contact support.'**
  String get paymentFailedDescription;

  /// No description provided for @paymentCancelledDescription.
  ///
  /// In en, this message translates to:
  /// **'This transaction has been cancelled. No charges were made.'**
  String get paymentCancelledDescription;

  /// No description provided for @transactionSummary.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTION SUMMARY'**
  String get transactionSummary;

  /// No description provided for @pricePerGram.
  ///
  /// In en, this message translates to:
  /// **'Price Per Gram'**
  String get pricePerGram;

  /// No description provided for @transactionNumber.
  ///
  /// In en, this message translates to:
  /// **'Transaction Number'**
  String get transactionNumber;

  /// No description provided for @totalPayment.
  ///
  /// In en, this message translates to:
  /// **'Total Payment'**
  String get totalPayment;

  /// No description provided for @viewTransactionDetail.
  ///
  /// In en, this message translates to:
  /// **'View Transaction Detail'**
  String get viewTransactionDetail;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @checkStatus.
  ///
  /// In en, this message translates to:
  /// **'Check Status'**
  String get checkStatus;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get unitPrice;

  /// No description provided for @totalReceived.
  ///
  /// In en, this message translates to:
  /// **'Total Received'**
  String get totalReceived;

  /// No description provided for @confirmSale.
  ///
  /// In en, this message translates to:
  /// **'Confirm Sale'**
  String get confirmSale;

  /// No description provided for @confirmPurchaseButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Purchase'**
  String get confirmPurchaseButton;

  /// No description provided for @equivalentWith.
  ///
  /// In en, this message translates to:
  /// **'Equivalent with {amount}'**
  String equivalentWith(Object amount);

  /// No description provided for @yourGoldBalance.
  ///
  /// In en, this message translates to:
  /// **'Your Gold Balance'**
  String get yourGoldBalance;

  /// No description provided for @currentGoldBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Gold Balance'**
  String get currentGoldBalance;

  /// No description provided for @disbursementAccount.
  ///
  /// In en, this message translates to:
  /// **'Disbursement Account'**
  String get disbursementAccount;

  /// No description provided for @purchaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Purchase Amount'**
  String get purchaseAmount;

  /// No description provided for @saleAmount.
  ///
  /// In en, this message translates to:
  /// **'Sale Amount'**
  String get saleAmount;

  /// No description provided for @metodePembayaran.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get metodePembayaran;

  /// No description provided for @transactionDate.
  ///
  /// In en, this message translates to:
  /// **'Transaction Date'**
  String get transactionDate;

  /// No description provided for @transactionType.
  ///
  /// In en, this message translates to:
  /// **'Transaction Type'**
  String get transactionType;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No Notifications Yet'**
  String get noNotifications;

  /// No description provided for @noNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'We\'ll notify you when something important happens.'**
  String get noNotificationsDesc;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(Object count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(Object count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(Object count);

  /// No description provided for @notifTopupTitle.
  ///
  /// In en, this message translates to:
  /// **'Top-up Successful!'**
  String get notifTopupTitle;

  /// No description provided for @notifTopupBody.
  ///
  /// In en, this message translates to:
  /// **'You have successfully topped up {amount}'**
  String notifTopupBody(Object amount);

  /// No description provided for @notifTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer Successful!'**
  String get notifTransferTitle;

  /// No description provided for @notifTransferBody.
  ///
  /// In en, this message translates to:
  /// **'You have successfully sent {amount} to {destination}'**
  String notifTransferBody(Object amount, Object destination);

  /// No description provided for @notifWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Processing'**
  String get notifWithdrawTitle;

  /// No description provided for @notifWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'Your withdrawal of {amount} to {bank} is being processed'**
  String notifWithdrawBody(Object amount, Object bank);

  /// No description provided for @notifBankLinkedTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Linked'**
  String get notifBankLinkedTitle;

  /// No description provided for @notifBankLinkedBody.
  ///
  /// In en, this message translates to:
  /// **'Your bank account has been successfully verified'**
  String get notifBankLinkedBody;

  /// No description provided for @notifBuyGoldTitle.
  ///
  /// In en, this message translates to:
  /// **'Gold Purchase Successful!'**
  String get notifBuyGoldTitle;

  /// No description provided for @notifBuyGoldBody.
  ///
  /// In en, this message translates to:
  /// **'You just bought {grams} gr of gold for {total}'**
  String notifBuyGoldBody(Object grams, Object total);

  /// No description provided for @notifSellGoldTitle.
  ///
  /// In en, this message translates to:
  /// **'Gold Sale Successful!'**
  String get notifSellGoldTitle;

  /// No description provided for @notifSellGoldBody.
  ///
  /// In en, this message translates to:
  /// **'You just sold {grams} gr of gold for {total}'**
  String notifSellGoldBody(Object grams, Object total);

  /// No description provided for @notifFaceVerifiedTitle.
  ///
  /// In en, this message translates to:
  /// **'Face Verification Successful'**
  String get notifFaceVerifiedTitle;

  /// No description provided for @notifFaceVerifiedBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is now fully verified. Happy investing!'**
  String get notifFaceVerifiedBody;

  /// No description provided for @notifPriceAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Gold Price Alert {emoji}'**
  String notifPriceAlertTitle(Object emoji);

  /// No description provided for @notifPriceAlertBody.
  ///
  /// In en, this message translates to:
  /// **'Gold price is currently {direction} {percent}%. Current price: {price}'**
  String notifPriceAlertBody(Object direction, Object percent, Object price);

  /// No description provided for @notifDailyUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\\\'s Price Update ☀️'**
  String get notifDailyUpdateTitle;

  /// No description provided for @notifDailyUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'Good morning! Gold price today opened at {price}. Time to save?'**
  String notifDailyUpdateBody(Object price);

  /// No description provided for @notifAiInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Investment Recommendation 🤖'**
  String get notifAiInsightTitle;

  /// No description provided for @notifGoalReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'Target Reached! 🎉'**
  String get notifGoalReachedTitle;

  /// No description provided for @notifGoalReachedBody.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Your goal \\\"{title}\\\" has reached the target of {target} gr.'**
  String notifGoalReachedBody(Object target, Object title);

  /// No description provided for @notifGoalHalfwayTitle.
  ///
  /// In en, this message translates to:
  /// **'50% Target Reached! 💪'**
  String get notifGoalHalfwayTitle;

  /// No description provided for @errorDailyLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Daily transaction limit reached (max 20 transactions per day)'**
  String get errorDailyLimitReached;

  /// No description provided for @cancelTransaction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelTransaction;

  /// No description provided for @cancelTransactionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this transaction?'**
  String get cancelTransactionConfirm;

  /// No description provided for @transactionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Transaction successfully cancelled'**
  String get transactionCancelled;

  /// No description provided for @transactionCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel transaction'**
  String get transactionCancelFailed;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @notifGoalHalfwayBody.
  ///
  /// In en, this message translates to:
  /// **'Great job! You are halfway to achieving your goal \"{title}\".'**
  String notifGoalHalfwayBody(Object title);

  /// No description provided for @outlet.
  ///
  /// In en, this message translates to:
  /// **'Outlet'**
  String get outlet;

  /// No description provided for @selectOutlet.
  ///
  /// In en, this message translates to:
  /// **'Select Nearest Outlet'**
  String get selectOutlet;

  /// No description provided for @pleaseSelectOutlet.
  ///
  /// In en, this message translates to:
  /// **'Please select an outlet first'**
  String get pleaseSelectOutlet;

  /// No description provided for @outletJakartaCentral.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Central (Jakarta)'**
  String get outletJakartaCentral;

  /// No description provided for @outletJakartaSouth.
  ///
  /// In en, this message translates to:
  /// **'GoldKu South (Jakarta)'**
  String get outletJakartaSouth;

  /// No description provided for @outletJakartaWest.
  ///
  /// In en, this message translates to:
  /// **'GoldKu West (Jakarta)'**
  String get outletJakartaWest;

  /// No description provided for @outletJakartaNorth.
  ///
  /// In en, this message translates to:
  /// **'GoldKu North (Jakarta)'**
  String get outletJakartaNorth;

  /// No description provided for @outletJakartaEast.
  ///
  /// In en, this message translates to:
  /// **'GoldKu East (Jakarta)'**
  String get outletJakartaEast;

  /// No description provided for @outletBandung.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Bandung'**
  String get outletBandung;

  /// No description provided for @outletSurabaya.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Surabaya'**
  String get outletSurabaya;

  /// No description provided for @outletMedan.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Medan'**
  String get outletMedan;

  /// No description provided for @outletMakassar.
  ///
  /// In en, this message translates to:
  /// **'GoldKu Makassar'**
  String get outletMakassar;

  /// No description provided for @cardSettings.
  ///
  /// In en, this message translates to:
  /// **'Card Settings'**
  String get cardSettings;

  /// No description provided for @cardSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage card details & validity'**
  String get cardSettingsSubtitle;

  /// No description provided for @cardInfo.
  ///
  /// In en, this message translates to:
  /// **'Card Information'**
  String get cardInfo;

  /// No description provided for @cifNumber.
  ///
  /// In en, this message translates to:
  /// **'CIF Number'**
  String get cifNumber;

  /// No description provided for @goldAccountNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Gold Account No.'**
  String get goldAccountNumberLabel;

  /// No description provided for @cardValidity.
  ///
  /// In en, this message translates to:
  /// **'Validity Period'**
  String get cardValidity;

  /// No description provided for @cardStatus.
  ///
  /// In en, this message translates to:
  /// **'Card Status'**
  String get cardStatus;

  /// No description provided for @cardManagement.
  ///
  /// In en, this message translates to:
  /// **'Card Management'**
  String get cardManagement;

  /// No description provided for @extendValidity.
  ///
  /// In en, this message translates to:
  /// **'Extend Validity Period'**
  String get extendValidity;

  /// No description provided for @extendValiditySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Extend your e-wallet card validity'**
  String get extendValiditySubtitle;

  /// No description provided for @changeCardDesign.
  ///
  /// In en, this message translates to:
  /// **'Change Card Design'**
  String get changeCardDesign;

  /// No description provided for @temporaryBlock.
  ///
  /// In en, this message translates to:
  /// **'Temporary Block'**
  String get temporaryBlock;

  /// No description provided for @extendConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Extend Validity'**
  String get extendConfirmTitle;

  /// No description provided for @extendConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to extend your GoldKu Pay card validity for the next 5 years?'**
  String get extendConfirmMessage;

  /// No description provided for @extendSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Card validity successfully extended until {date}!'**
  String extendSuccessMessage(Object date);

  /// No description provided for @featureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature will be available soon'**
  String get featureComingSoon;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get cardNumber;

  /// No description provided for @cardIssuedBy.
  ///
  /// In en, this message translates to:
  /// **'Virtual Card issued by GoldKu Financial Services.'**
  String get cardIssuedBy;

  /// No description provided for @cardSecureDesc.
  ///
  /// In en, this message translates to:
  /// **'Transactions are protected by end-to-end encryption.'**
  String get cardSecureDesc;

  /// No description provided for @secureLabel.
  ///
  /// In en, this message translates to:
  /// **'SECURE'**
  String get secureLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

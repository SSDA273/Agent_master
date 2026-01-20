// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Welcome back to`
  String get welcomeAgent {
    return Intl.message(
      'Welcome back to',
      name: 'welcomeAgent',
      desc: '',
      args: [],
    );
  }

  /// `Agent ID`
  String get agentID {
    return Intl.message(
      'Agent ID',
      name: 'agentID',
      desc: '',
      args: [],
    );
  }

  /// `Enter your agent ID`
  String get enterAgent {
    return Intl.message(
      'Enter your agent ID',
      name: 'enterAgent',
      desc: '',
      args: [],
    );
  }

  /// `Enter your Password`
  String get enterPwd {
    return Intl.message(
      'Enter your Password',
      name: 'enterPwd',
      desc: '',
      args: [],
    );
  }

  /// `Your Total Earnings`
  String get yourTotalEarnings {
    return Intl.message(
      'Your Total Earnings',
      name: 'yourTotalEarnings',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Transaction History`
  String get transactionHistory {
    return Intl.message(
      'Transaction History',
      name: 'transactionHistory',
      desc: '',
      args: [],
    );
  }

  /// `New Transaction`
  String get newTransaction {
    return Intl.message(
      'New Transaction',
      name: 'newTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message(
      'Today',
      name: 'today',
      desc: '',
      args: [],
    );
  }

  /// `This Week`
  String get week {
    return Intl.message(
      'This Week',
      name: 'week',
      desc: '',
      args: [],
    );
  }

  /// `This Month`
  String get month {
    return Intl.message(
      'This Month',
      name: 'month',
      desc: '',
      args: [],
    );
  }

  /// `Remittance`
  String get remittance {
    return Intl.message(
      'Remittance',
      name: 'remittance',
      desc: '',
      args: [],
    );
  }

  /// `Bill Pay`
  String get billPay {
    return Intl.message(
      'Bill Pay',
      name: 'billPay',
      desc: '',
      args: [],
    );
  }

  /// `Customer Serviced`
  String get custServiced {
    return Intl.message(
      'Customer Serviced',
      name: 'custServiced',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message(
      'Success',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Choose an Entity`
  String get chooseEntity {
    return Intl.message(
      'Choose an Entity',
      name: 'chooseEntity',
      desc: '',
      args: [],
    );
  }

  /// `Choose an Emirates ID`
  String get chooseEmID {
    return Intl.message(
      'Choose an Emirates ID',
      name: 'chooseEmID',
      desc: '',
      args: [],
    );
  }

  /// `Search Emirates ID`
  String get searchEmID {
    return Intl.message(
      'Search Emirates ID',
      name: 'searchEmID',
      desc: '',
      args: [],
    );
  }

  /// `No Records Found`
  String get noRecordsFound {
    return Intl.message(
      'No Records Found',
      name: 'noRecordsFound',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Earning Transactions`
  String get earningTransactions {
    return Intl.message(
      'Earning Transactions',
      name: 'earningTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Signout of your account?`
  String get signoutYourAccount {
    return Intl.message(
      'Signout of your account?',
      name: 'signoutYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `You will loose on your credentials once logged out.`
  String get logoutAlert {
    return Intl.message(
      'You will loose on your credentials once logged out.',
      name: 'logoutAlert',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Signout`
  String get signout {
    return Intl.message(
      'Signout',
      name: 'signout',
      desc: '',
      args: [],
    );
  }

  /// `Instant money transfer to your family and friends`
  String get familyFriend {
    return Intl.message(
      'Instant money transfer to your family and friends',
      name: 'familyFriend',
      desc: '',
      args: [],
    );
  }

  /// `Pay bills sitting at home and never worry again`
  String get sittingAtHome {
    return Intl.message(
      'Pay bills sitting at home and never worry again',
      name: 'sittingAtHome',
      desc: '',
      args: [],
    );
  }

  /// `Scan and receive money`
  String get scanAndReceive {
    return Intl.message(
      'Scan and receive money',
      name: 'scanAndReceive',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signIn {
    return Intl.message(
      'Sign In',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Customer ID`
  String get customerID {
    return Intl.message(
      'Customer ID',
      name: 'customerID',
      desc: '',
      args: [],
    );
  }

  /// `Enter your Customer ID`
  String get enterCustID {
    return Intl.message(
      'Enter your Customer ID',
      name: 'enterCustID',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `User with this username is does not exist`
  String get userNotExist {
    return Intl.message(
      'User with this username is does not exist',
      name: 'userNotExist',
      desc: '',
      args: [],
    );
  }

  /// `Confirm with OTP`
  String get confirmOTP {
    return Intl.message(
      'Confirm with OTP',
      name: 'confirmOTP',
      desc: '',
      args: [],
    );
  }

  /// `We have sent a verification code to your number`
  String get sentCodeTO {
    return Intl.message(
      'We have sent a verification code to your number',
      name: 'sentCodeTO',
      desc: '',
      args: [],
    );
  }

  /// `Confirm `
  String get confirm {
    return Intl.message(
      'Confirm ',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password`
  String get enterNewPassword {
    return Intl.message(
      'Enter New Password',
      name: 'enterNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter New Password`
  String get reEnterNewPwd {
    return Intl.message(
      'Re-enter New Password',
      name: 'reEnterNewPwd',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message(
      'Update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `Password Changed`
  String get passwordChanged {
    return Intl.message(
      'Password Changed',
      name: 'passwordChanged',
      desc: '',
      args: [],
    );
  }

  /// `Bill Payment`
  String get billPayment {
    return Intl.message(
      'Bill Payment',
      name: 'billPayment',
      desc: '',
      args: [],
    );
  }

  /// `Hi`
  String get hi {
    return Intl.message(
      'Hi',
      name: 'hi',
      desc: '',
      args: [],
    );
  }

  /// `on behalf of`
  String get onBehalfOf {
    return Intl.message(
      'on behalf of',
      name: 'onBehalfOf',
      desc: '',
      args: [],
    );
  }

  /// `Send Money`
  String get sendMoney {
    return Intl.message(
      'Send Money',
      name: 'sendMoney',
      desc: '',
      args: [],
    );
  }

  /// `Rewards Points`
  String get rewardsPoints {
    return Intl.message(
      'Rewards Points',
      name: 'rewardsPoints',
      desc: '',
      args: [],
    );
  }

  /// `Super Savings`
  String get superSavings {
    return Intl.message(
      'Super Savings',
      name: 'superSavings',
      desc: '',
      args: [],
    );
  }

  /// `Scan & Pay`
  String get scanPay {
    return Intl.message(
      'Scan & Pay',
      name: 'scanPay',
      desc: '',
      args: [],
    );
  }

  /// `Get the best money transfer rates today.`
  String get bestRates {
    return Intl.message(
      'Get the best money transfer rates today.',
      name: 'bestRates',
      desc: '',
      args: [],
    );
  }

  /// `Compare all money exchange houses & send`
  String get compareMoney {
    return Intl.message(
      'Compare all money exchange houses & send',
      name: 'compareMoney',
      desc: '',
      args: [],
    );
  }

  /// `FROM`
  String get from {
    return Intl.message(
      'FROM',
      name: 'from',
      desc: '',
      args: [],
    );
  }

  /// `TO`
  String get to {
    return Intl.message(
      'TO',
      name: 'to',
      desc: '',
      args: [],
    );
  }

  /// `YOU SEND`
  String get youSend {
    return Intl.message(
      'YOU SEND',
      name: 'youSend',
      desc: '',
      args: [],
    );
  }

  /// `THEY RECEIVE`
  String get theyReceive {
    return Intl.message(
      'THEY RECEIVE',
      name: 'theyReceive',
      desc: '',
      args: [],
    );
  }

  /// `Conversion Rate`
  String get conversionRate {
    return Intl.message(
      'Conversion Rate',
      name: 'conversionRate',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Fee`
  String get transferFee {
    return Intl.message(
      'Transfer Fee',
      name: 'transferFee',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select {
    return Intl.message(
      'Select',
      name: 'select',
      desc: '',
      args: [],
    );
  }

  /// `Explore latest exchange house rates today`
  String get exploreRateText {
    return Intl.message(
      'Explore latest exchange house rates today',
      name: 'exploreRateText',
      desc: '',
      args: [],
    );
  }

  /// `Showing today's top 3 best results.`
  String get todayTop {
    return Intl.message(
      'Showing today\'s top 3 best results.',
      name: 'todayTop',
      desc: '',
      args: [],
    );
  }

  /// `See all Exchange Houses`
  String get seeExchangeHouses {
    return Intl.message(
      'See all Exchange Houses',
      name: 'seeExchangeHouses',
      desc: '',
      args: [],
    );
  }

  /// `Pay bills & win points`
  String get payWinPoints {
    return Intl.message(
      'Pay bills & win points',
      name: 'payWinPoints',
      desc: '',
      args: [],
    );
  }

  /// `Use your wallet points to shop more`
  String get useWallet {
    return Intl.message(
      'Use your wallet points to shop more',
      name: 'useWallet',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get change {
    return Intl.message(
      'Change',
      name: 'change',
      desc: '',
      args: [],
    );
  }

  /// `Invite friends & earn`
  String get inviteFriendsEarn {
    return Intl.message(
      'Invite friends & earn',
      name: 'inviteFriendsEarn',
      desc: '',
      args: [],
    );
  }

  /// `Invite your friends and earn 20 points use for further shopping.`
  String get inviteFriend {
    return Intl.message(
      'Invite your friends and earn 20 points use for further shopping.',
      name: 'inviteFriend',
      desc: '',
      args: [],
    );
  }

  /// `Copy your code`
  String get copyCode {
    return Intl.message(
      'Copy your code',
      name: 'copyCode',
      desc: '',
      args: [],
    );
  }

  /// `Invite `
  String get invite {
    return Intl.message(
      'Invite ',
      name: 'invite',
      desc: '',
      args: [],
    );
  }

  /// `Choose Exchange House`
  String get chooseExchange {
    return Intl.message(
      'Choose Exchange House',
      name: 'chooseExchange',
      desc: '',
      args: [],
    );
  }

  /// `Time Taken`
  String get timeTaken {
    return Intl.message(
      'Time Taken',
      name: 'timeTaken',
      desc: '',
      args: [],
    );
  }

  /// `days`
  String get days {
    return Intl.message(
      'days',
      name: 'days',
      desc: '',
      args: [],
    );
  }

  /// `Showing  results`
  String get showingResults {
    return Intl.message(
      'Showing  results',
      name: 'showingResults',
      desc: '',
      args: [],
    );
  }

  /// `Receive Money through Sender Scan`
  String get receiveScanText {
    return Intl.message(
      'Receive Money through Sender Scan',
      name: 'receiveScanText',
      desc: '',
      args: [],
    );
  }

  /// `Request sender to scan this QR code.`
  String get qrDescription {
    return Intl.message(
      'Request sender to scan this QR code.',
      name: 'qrDescription',
      desc: '',
      args: [],
    );
  }

  /// `Share your QR Code`
  String get shareQRCode {
    return Intl.message(
      'Share your QR Code',
      name: 'shareQRCode',
      desc: '',
      args: [],
    );
  }

  /// `Logout from`
  String get logotFrom {
    return Intl.message(
      'Logout from',
      name: 'logotFrom',
      desc: '',
      args: [],
    );
  }

  /// `Exit`
  String get exit {
    return Intl.message(
      'Exit',
      name: 'exit',
      desc: '',
      args: [],
    );
  }

  /// `Signout of oBo account ?`
  String get signoutOboAccount {
    return Intl.message(
      'Signout of oBo account ?',
      name: 'signoutOboAccount',
      desc: '',
      args: [],
    );
  }

  /// `You will loose on oBo credentials once logged out.`
  String get logoutOBOAlert {
    return Intl.message(
      'You will loose on oBo credentials once logged out.',
      name: 'logoutOBOAlert',
      desc: '',
      args: [],
    );
  }

  /// `Recurring Transaction`
  String get recurringTransaction {
    return Intl.message(
      'Recurring Transaction',
      name: 'recurringTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Manage WPS Card`
  String get mangeWpsCard {
    return Intl.message(
      'Manage WPS Card',
      name: 'mangeWpsCard',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Feel free to ask , We are ready to help`
  String get helpText {
    return Intl.message(
      'Feel free to ask , We are ready to help',
      name: 'helpText',
      desc: '',
      args: [],
    );
  }

  /// `Instant money transfer to your family and friends`
  String get onboarding1 {
    return Intl.message(
      'Instant money transfer to your family and friends',
      name: 'onboarding1',
      desc: '',
      args: [],
    );
  }

  /// `Pay bills sitting at home and never worry again`
  String get onboarding2 {
    return Intl.message(
      'Pay bills sitting at home and never worry again',
      name: 'onboarding2',
      desc: '',
      args: [],
    );
  }

  /// `Scan and receive money`
  String get onboarding3 {
    return Intl.message(
      'Scan and receive money',
      name: 'onboarding3',
      desc: '',
      args: [],
    );
  }

  /// `Didn't received messsage?`
  String get didNotReceived {
    return Intl.message(
      'Didn\'t received messsage?',
      name: 'didNotReceived',
      desc: '',
      args: [],
    );
  }

  /// `Resend OTP`
  String get resendOTP {
    return Intl.message(
      'Resend OTP',
      name: 'resendOTP',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the value`
  String get pleaseEnterTheValue {
    return Intl.message(
      'Please enter the value',
      name: 'pleaseEnterTheValue',
      desc: '',
      args: [],
    );
  }

  /// `Available Balance`
  String get availableBalance {
    return Intl.message(
      'Available Balance',
      name: 'availableBalance',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'fil'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'ml'),
      Locale.fromSubtags(languageCode: 'ne'),
      Locale.fromSubtags(languageCode: 'ta'),
      Locale.fromSubtags(languageCode: 'ur'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}

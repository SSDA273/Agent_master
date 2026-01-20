import 'package:unitey_agent/screens/agent_dashboard/agent_transaction_screen.dart';
import 'package:unitey_agent/screens/agent_dashboard/customer_transactions_screen.dart';
import 'package:unitey_agent/screens/agent_dashboard/main_agent_screen.dart';
import 'package:unitey_agent/screens/agent_dashboard/reset_pin_screen.dart';
import 'package:unitey_agent/screens/entity_selection/entity_selection_screen.dart';
import 'package:unitey_agent/screens/intro/onboarding_screen.dart';
import 'package:unitey_agent/screens/intro/splash_screen.dart';
import 'package:unitey_agent/screens/login/forgot_password_screen.dart';
import 'package:unitey_agent/screens/main_screen.dart';
import '../screens/home/exchange_houses_list/exchange_houses_list_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/home/pay_bills/pay_bills_details_screen.dart';
import '../screens/home/profile/edit_screen/profile_edit_screen.dart';
import '../screens/home/profile/profile_screen.dart';
import '../screens/intro/language_selection_screen.dart';
import '../screens/login/finger_print_screen.dart';
import '../screens/login/login_screen.dart';

const String splashRoute = "/intro";
const String languageRoute = "/language";
const String loginRoute = "/login";
const String forgotRoute = "/forgot";
const String pinRoute = "/pin";
const String forgotNumberRoute = "/forgotNumber";
const String signupRoute = "/signup";
const String onBoardingRoute = "/onBoarding";
const String mainRoute = "/main";
const String homeRoute = "/home";
const String exchangeHousesListRoute = "/exchangeHousesList";
const String addBeneficiaryRoute = "/addBeneficiary";
const String profileRoute = "/profile";
const String editProfileRoute = "/editProfile";
const String payBillsDetailsRoute = "/payBillsDetails";
const String agentTransactionRoute = "/agentTransaction";
const String customerTransactionRoute = "/customerTransaction";
const String selectEntityRoute = "/selectEntity";
const String changePinRoute = "/changePin";

final routes = {
  splashRoute: (context) => const SplashScreen(),
  languageRoute: (context) => const LanguageSelectionScreen(),
  loginRoute: (context) => const LoginScreen(),
  forgotRoute: (context) => const ForgotPasswordScreen(),
  pinRoute: (context) => const FingerPrintScreen(),
  onBoardingRoute: (context) => const OnBoardingScreen(),
  mainRoute: (context) => const MainAgentScreen(),
  homeRoute: (context) => const MainScreen(),
  exchangeHousesListRoute: (context) => const ExchangeHousesListScreen(),
  profileRoute: (context) => const ProfileScreen(),
  editProfileRoute: (context) => const EditProfileScreen(),
  payBillsDetailsRoute: (context) => const PayBillsDetailsScreen(),
  agentTransactionRoute: (context) => const AgentTransactionScreen(),
  customerTransactionRoute: (context) => const CustomerTransactionScreen(),
  selectEntityRoute: (context) => const EntitySelectionScreen(),
  changePinRoute: (context) => const ChangePinScreen(),
};

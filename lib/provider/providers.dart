import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:unitey_agent/core/notifier/account_details_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/agent_balance_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/bills_report_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/customer_transaction_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/recent_transactions_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/remittance_report_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/users_report_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/auth_send_otp_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/forgot/forgot_password_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/forgot/forgot_user_id_send_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/pin_login_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/reset_pin/reset_otp_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/reset_pin/reset_pin_notifier.dart';
import 'package:unitey_agent/core/notifier/beneficiary/beneficiary_list_notifier.dart';
import 'package:unitey_agent/core/notifier/beneficiary/delete_beneficiary_notifier.dart';
import 'package:unitey_agent/core/notifier/beneficiary/pay_remittance_notifier.dart';
import 'package:unitey_agent/core/notifier/beneficiary/upload_beneficiary_image_notifier.dart';
import 'package:unitey_agent/core/notifier/bill/bill_list_notifier.dart';
import 'package:unitey_agent/core/notifier/bill/bill_service_fee_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/auth_notifier.dart';
import 'package:unitey_agent/core/notifier/billers/billers_list_notifier.dart';
import 'package:unitey_agent/core/notifier/billers/billers_type_notifier.dart';
import 'package:unitey_agent/core/notifier/billers/pay_bill_notifier.dart';
import 'package:unitey_agent/core/notifier/billers/recent_billers_notifier.dart';
import 'package:unitey_agent/core/notifier/change_language_notifier.dart';
import 'package:unitey_agent/core/notifier/colors_notifier/colors_notifier.dart';
import 'package:unitey_agent/core/notifier/customer/change_password/reset_password_notifier.dart';
import 'package:unitey_agent/core/notifier/customer/change_password/reset_verify_notifier.dart';
import 'package:unitey_agent/core/notifier/customer/customer_profile_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_info_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_list_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_verify_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_upload_front_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/fee_calculation_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/currency_list_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/exchange_house_list_provider.dart';
import 'package:unitey_agent/core/notifier/otp_generate_notifier.dart';
import 'package:unitey_agent/core/notifier/otp_validation_notifier.dart';
import '../core/notifier/auth/forgot/forgot_verify_otp_notifier.dart';
import '../core/notifier/auth/sign_up/emirates_id_notifier.dart';
import '../core/notifier/auth/sign_up/signup_verify_otp_notifier.dart';
import '../core/notifier/bill/international/intenational_plan_notifier.dart';
import '../core/notifier/bill/international/international_circle_notifier.dart';
import '../core/notifier/bill/international/international_country_notifier.dart';
import '../core/notifier/bill/international/international_operator_notifier.dart';
import '../core/notifier/entity_selection_notifier/customer_auth_otp_notifier.dart';
import '../core/notifier/gieom/get_gieom_instruction_notifier.dart';
import '../core/notifier/gieom/gieom_face_match_notifier.dart';
import '../core/notifier/gieom/gieom_fetch_notifier.dart';
import '../core/notifier/gieom/gieom_liveness_notifier.dart';
import '../core/notifier/gieom/gieom_process_notifier.dart';
import '../core/notifier/gieom/gieom_token_notifier.dart';
import '../core/notifier/gieom/gieom_upload_back_notifier.dart';
import '../core/notifier/upload_image_notifier.dart';
import 'beneficiary_select_notifier.dart';
import 'biller_select_notifier.dart';
import 'international_bill_selector.dart';

List<SingleChildWidget> providers = [...remoteProvider];

//independent providers
List<SingleChildWidget> remoteProvider = [

  //Gieom
  ChangeNotifierProvider(create: (_) => GieomTokenNotifier()),
  ChangeNotifierProvider(create: (_) => GieomUploadFrontNotifier()),
  ChangeNotifierProvider(create: (_) => GieomUploadBackNotifier()),
  ChangeNotifierProvider(create: (_) => GieomProcessNotifier()),
  ChangeNotifierProvider(create: (_) => GieomFetchNotifier()),
  ChangeNotifierProvider(create: (_) => GetGieomInstructionNotifier()),
  ChangeNotifierProvider(create: (_) => GieomLivenessNotifier()),
  ChangeNotifierProvider(create: (_) => GieomFaceMatchNotifier()),

  //Sign up
  ChangeNotifierProvider(create: (_) => EmiratesIdNotifier()),
  ChangeNotifierProvider(create: (_) => SignUpOTPValidationNotifier()),

  //Image Upload
  ChangeNotifierProvider(create: (_) => UploadImageNotifier()),


  ChangeNotifierProvider(create: (_) => ChangeLanguageNotifier()),
  ChangeNotifierProvider(create: (_) => AuthenticationNotifier()),
  ChangeNotifierProvider(create: (_) => OTPGenerateNotifier()),
  ChangeNotifierProvider(create: (_) => OTPValidationNotifier()),
  ChangeNotifierProvider(create: (_) => BeneficiaryListNotifier()),
  ChangeNotifierProvider(create: (_) => BillersTypeNotifier()),
  ChangeNotifierProvider(create: (_) => PayBillNotifier()),
  ChangeNotifierProvider(create: (_) => PayRemittanceNotifier()),
  ChangeNotifierProvider(create: (_) => AccountDetailsNotifier()),
  ChangeNotifierProvider(create: (_) => BeneficiarySelectNotifier()),
  ChangeNotifierProvider(create: (_) => BillListNotifier()),
  ChangeNotifierProvider(create: (_) => BillerListNotifier()),
  ChangeNotifierProvider(create: (_) => BillsSelectionNotifier()),
  ChangeNotifierProvider(create: (_) => CurrencyListNotifier()),
  ChangeNotifierProvider(create: (_) => ExchangeHouseListNotifier()),
  ChangeNotifierProvider(create: (_) => CustomerProfileNotifier()),
  ChangeNotifierProvider(create: (_) => DeleteBeneficiaryNotifier()),
  ChangeNotifierProvider(create: (_) => UploadBeneficiaryImageNotifier()),
  ChangeNotifierProvider(create: (_) => BillServiceFeeNotifier()),
  ChangeNotifierProvider(create: (_) => EntityInfoNotifier()),
  ChangeNotifierProvider(create: (_) => AuthSendOTPNotifier()),
  ChangeNotifierProvider(create: (_) => ResetVerifyNotifier()),
  ChangeNotifierProvider(create: (_) => ColorsNotifier()),
  ChangeNotifierProvider(create: (_) => PinLoginNotifier()),
  ChangeNotifierProvider(create: (_) => RecentBillersNotifier()),
  ChangeNotifierProvider(create: (_) => CustomerAuthOTPNotifier()),
  ChangeNotifierProvider(create: (_) => CustomerListNotifier()),
  ChangeNotifierProvider(create: (_) => CustomerVerifyNotifier()),
  ChangeNotifierProvider(create: (_) => EntityListNotifier()),
  ChangeNotifierProvider(create: (_) => ResetPasswordNotifier()),
  ChangeNotifierProvider(create: (_) => ResetOTPNotifier()),
  ChangeNotifierProvider(create: (_) => ResetPinNotifier()),
  ChangeNotifierProvider(create: (_) => ForgotUserIDSendNotifier()),
  ChangeNotifierProvider(create: (_) => ForgotPasswordNotifier()),
  ChangeNotifierProvider(create: (_) => ForgotVerifyOTPNotifier()),
  ChangeNotifierProvider(create: (_) => AgentBalanceNotifier()),
  ChangeNotifierProvider(create: (_) => RemittanceReportNotifier()),
  ChangeNotifierProvider(create: (_) => BillsReportNotifier()),
  ChangeNotifierProvider(create: (_) => UsersReportNotifier()),
  ChangeNotifierProvider(create: (_) => AgentRecentTransactionsNotifier()),
  ChangeNotifierProvider(create: (_) => CustomerTransactionsNotifier()),
  ChangeNotifierProvider(create: (_) => FeeCalculationNotifier()),
  ChangeNotifierProvider(create: (_) => InternationalPlanNotifier()),
  ChangeNotifierProvider(create: (_) => InternationalCircleNotifier()),
  ChangeNotifierProvider(create: (_) => InternationalOperatorNotifier()),
  ChangeNotifierProvider(create: (_) => InternationalCountryNotifier()),
  ChangeNotifierProvider(create: (_) => InternationalBillSelector()),
];

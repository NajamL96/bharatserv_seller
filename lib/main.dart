import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart' hide ModalBottomSheetRoute;
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:bharatserv_seller/services/app_string_service.dart';
import 'package:bharatserv_seller/services/auth_services/change_pass_service.dart';
import 'package:bharatserv_seller/services/auth_services/email_verify_service.dart';
import 'package:bharatserv_seller/services/auth_services/login_service.dart';
import 'package:bharatserv_seller/services/auth_services/logout_service.dart';
import 'package:bharatserv_seller/services/auth_services/reset_password_service.dart';
import 'package:bharatserv_seller/services/auth_services/signup_service.dart';
import 'package:bharatserv_seller/services/cat_subcat_dropdown_service_for_edit_service.dart';
import 'package:bharatserv_seller/services/category_subcat_dropdown_service.dart';
import 'package:bharatserv_seller/services/chart_service.dart';
import 'package:bharatserv_seller/services/country_states_service.dart';
import 'package:bharatserv_seller/services/dashboard_service.dart';
import 'package:bharatserv_seller/services/deactivate_account_service.dart';
import 'package:bharatserv_seller/services/jobs/job_conversation_service.dart';
import 'package:bharatserv_seller/services/jobs/job_details_service.dart';
import 'package:bharatserv_seller/services/jobs/job_list_service.dart';
import 'package:bharatserv_seller/services/jobs/new_jobs_service.dart';
import 'package:bharatserv_seller/services/live_chat/chat_list_service.dart';
import 'package:bharatserv_seller/services/live_chat/chat_message_service.dart';
import 'package:bharatserv_seller/services/my_services/attribute_service.dart';
import 'package:bharatserv_seller/services/my_services/create_services_service.dart';
import 'package:bharatserv_seller/services/my_services/edit_attribute_service.dart';
import 'package:bharatserv_seller/services/my_services/my_services_service.dart';
import 'package:bharatserv_seller/services/order_details_service.dart';
import 'package:bharatserv_seller/services/orders_service.dart';
import 'package:bharatserv_seller/services/payments_service/gateway_services/bank_transfer_service.dart';
import 'package:bharatserv_seller/services/payments_service/payment_details_service.dart';
import 'package:bharatserv_seller/services/payments_service/payment_service.dart';
import 'package:bharatserv_seller/services/payout_details_service.dart';
import 'package:bharatserv_seller/services/payout_history_service.dart';
import 'package:bharatserv_seller/services/permissions_service.dart';
import 'package:bharatserv_seller/services/profile_edit_service.dart';
import 'package:bharatserv_seller/services/profile_service.dart';
import 'package:bharatserv_seller/services/profile_verify_service.dart';
import 'package:bharatserv_seller/services/push_notification_service.dart';
import 'package:bharatserv_seller/services/recent_orders_service.dart';
import 'package:bharatserv_seller/services/report_services/report_message_service.dart';
import 'package:bharatserv_seller/services/report_services/report_service.dart';
import 'package:bharatserv_seller/services/rtl_service.dart';
import 'package:bharatserv_seller/services/subscription_service.dart';
import 'package:bharatserv_seller/services/ticket_services/support_messages_service.dart';
import 'package:bharatserv_seller/services/ticket_services/support_ticket_service.dart';
import 'package:bharatserv_seller/services/wallet_service.dart';
import 'package:bharatserv_seller/services/withdraw_service.dart';
import 'package:bharatserv_seller/view/intro/splash.dart';

import 'services/payments_service/payment_gateway_list_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginService()),
        ChangeNotifierProvider(create: (_) => ProfileService()),
        ChangeNotifierProvider(create: (_) => ChangePassService()),
        ChangeNotifierProvider(create: (_) => EmailVerifyService()),
        ChangeNotifierProvider(create: (_) => LogoutService()),
        ChangeNotifierProvider(create: (_) => ResetPasswordService()),
        ChangeNotifierProvider(create: (_) => SignupService()),
        ChangeNotifierProvider(create: (_) => LoginService()),
        ChangeNotifierProvider(create: (_) => CountryStatesService()),
        ChangeNotifierProvider(create: (_) => RtlService()),
        ChangeNotifierProvider(create: (_) => SupportTicketService()),
        ChangeNotifierProvider(create: (_) => WithdrawService()),
        ChangeNotifierProvider(create: (_) => OrdersService()),
        ChangeNotifierProvider(create: (_) => OrderDetailsService()),
        ChangeNotifierProvider(create: (_) => ProfileVerifyService()),
        ChangeNotifierProvider(create: (_) => ProfileEditService()),
        ChangeNotifierProvider(create: (_) => DeactivateAccountService()),
        ChangeNotifierProvider(create: (_) => DashboardService()),
        ChangeNotifierProvider(create: (_) => RecentOrdersService()),
        ChangeNotifierProvider(create: (_) => SupportMessagesService()),
        ChangeNotifierProvider(create: (_) => PayoutHistoryService()),
        ChangeNotifierProvider(create: (_) => PaymentGatewayListService()),
        ChangeNotifierProvider(create: (_) => PayoutDetailsService()),
        ChangeNotifierProvider(create: (_) => ChartService()),
        ChangeNotifierProvider(create: (_) => AppStringService()),
        ChangeNotifierProvider(create: (_) => ChatListService()),
        ChangeNotifierProvider(create: (_) => ChatMessagesService()),
        ChangeNotifierProvider(create: (_) => SubscriptionService()),
        ChangeNotifierProvider(create: (_) => JobListService()),
        ChangeNotifierProvider(create: (_) => NewJobsService()),
        ChangeNotifierProvider(create: (_) => JobConversationService()),
        ChangeNotifierProvider(create: (_) => JobDetailsService()),
        ChangeNotifierProvider(create: (_) => WalletService()),
        ChangeNotifierProvider(create: (_) => PaymentService()),
        ChangeNotifierProvider(create: (_) => PaymentDetailsService()),
        ChangeNotifierProvider(create: (_) => BankTransferService()),
        ChangeNotifierProvider(create: (_) => PushNotificationService()),
        ChangeNotifierProvider(create: (_) => ReportService()),
        ChangeNotifierProvider(create: (_) => ReportMessagesService()),
        ChangeNotifierProvider(create: (_) => MyServicesService()),
        ChangeNotifierProvider(create: (_) => CategorySubCatDropdownService()),
        ChangeNotifierProvider(create: (_) => AttributeService()),
        ChangeNotifierProvider(create: (_) => EditAttributeService()),
        ChangeNotifierProvider(create: (_) => CreateServicesService()),
        ChangeNotifierProvider(create: (_) => PermissionsService()),

        //
        ChangeNotifierProvider(
            create: (_) => CatSubcatDropdownServiceForEditService()),
      ],
      child: MaterialApp(
        title: 'Bharatserv Seller',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

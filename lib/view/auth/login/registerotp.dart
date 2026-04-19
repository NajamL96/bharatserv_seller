import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../services/app_string_service.dart';
import '../../../services/auth_services/login_service.dart';
import '../../../services/auth_services/signup_service.dart';
import '../../../utils/common_helper.dart';
import '../../../utils/constant_colors.dart';
import '../../../utils/constant_styles.dart';
import '../../../utils/custom_input.dart';
import '../../../utils/others_helper.dart';
import '../signup/signup.dart';
import '../signup/signup_helper.dart';
import 'login.dart';

class RegisterOTPPage extends StatefulWidget {
  const RegisterOTPPage({Key? key, this.hasBackButton = true})
      : super(key: key);

  final hasBackButton;

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<RegisterOTPPage> {
  late bool _passwordVisible;
  bool otp = false;
  var verId;
  @override
  void initState() {
    super.initState();
    _passwordVisible = false;
  }

  final _formKey = GlobalKey<FormState>();

  TextEditingController phoneController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool keepLoggedIn = true;

  @override
  Widget build(BuildContext context) {
    ConstantColors cc = ConstantColors();
    return WillPopScope(
        onWillPop: () {
          Navigator.pushReplacement<void, void>(
            context,
            MaterialPageRoute<void>(
              builder: (BuildContext context) => const LoginPage(),
            ),
          );
          return Future.value(true);
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Listener(
            onPointerDown: (_) {
              FocusScopeNode currentFocus = FocusScope.of(context);
              if (!currentFocus.hasPrimaryFocus) {
                currentFocus.focusedChild?.unfocus();
              }
            },
            child: SingleChildScrollView(
              physics: physicsCommon,
              child: Consumer<AppStringService>(
                builder: (context, asProvider, child) => Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 230.0,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image:
                                  AssetImage('assets/images/login-slider.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 33,
                            ),

                            CommonHelper().titleCommon(
                                asProvider.getString('Welcome back! Register')),

                            const SizedBox(
                              height: 33,
                            ),

                            //Name ============>
                            otp
                                ? CommonHelper().labelCommon(
                                    asProvider.getString("Enter OTP"))
                                : CommonHelper().labelCommon(
                                    asProvider.getString("Phone No")),

                            otp
                                ? CustomInput(
                                    controller: otpController,
                                    validation: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your code.';
                                      }
                                      return null;
                                    },
                                    hintText: asProvider.getString(""),
                                    textInputAction: TextInputAction.next,
                                  )
                                : IntlPhoneField(
                                    decoration: SignupHelper()
                                        .phoneFieldDecoration(
                                            "Enter Phone No.", ""),
                                    controller: phoneController,
                                    initialCountryCode: 'IN',
                                    textAlign: TextAlign.left,
                                    onChanged: (phone) {},
                                  ),
                            const SizedBox(
                              height: 25,
                            ),

                            otp
                                ? Consumer<LoginService>(
                                    builder: (context, provider, child) =>
                                        CommonHelper().buttonOrange(
                                            asProvider.getString("Continue"),
                                            () async {
                                      if (provider.isloading == false) {
                                        if (_formKey.currentState!.validate()) {
                                          try {
                                            await FirebaseAuth.instance
                                                .signInWithCredential(
                                                    PhoneAuthProvider
                                                        .credential(
                                                            verificationId:
                                                                verId,
                                                            smsCode:
                                                                otpController
                                                                    .text));

                                            await Provider.of<SignupService>(
                                                    context,
                                                    listen: false)
                                                .setOtp(true);

                                            SharedPreferences prefs =
                                                await SharedPreferences
                                                    .getInstance();
                                            prefs.setString("otp", "true");
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        const SignupPage()));
                                          } catch (e) {
                                            OthersHelper().showToast(
                                                "Invalid code",
                                                ConstantColors().warningColor);
                                          }
                                          // Navigator.pushReplacement<void, void>(
                                          //   context,
                                          //   MaterialPageRoute<void>(
                                          //     builder: (BuildContext context) =>
                                          //         const LandingPage(),
                                          //   ),
                                          // );
                                        }
                                      }
                                    },
                                            isloading:
                                                provider.isloading == false
                                                    ? false
                                                    : true),
                                  )
                                : Consumer<LoginService>(
                                    builder: (context, provider, child) =>
                                        CommonHelper().buttonOrange(
                                            asProvider.getString("Send OTP"),
                                            () {
                                      if (provider.isloading == false) {
                                        print(phoneController.text);
                                        Future<bool> val = provider.registerOtp(
                                            "+91" + phoneController.text.trim(),
                                            context,
                                            keepLoggedIn);

                                        val.then((value) {
                                          print(value);
                                          if (value) {
                                            setState(() {
                                              otp = true;
                                            });

                                            FirebaseAuth _auth =
                                                FirebaseAuth.instance;

                                            _auth.verifyPhoneNumber(
                                                phoneNumber: "+91" +
                                                    phoneController.text,
                                                timeout: Duration(seconds: 60),
                                                verificationCompleted:
                                                    (AuthCredential
                                                        credential) async {},
                                                verificationFailed:
                                                    (exception) {
                                                  print(exception);
                                                },
                                                codeSent: (val, [value]) {
                                                  verId = val;
                                                },
                                                codeAutoRetrievalTimeout:
                                                    (val) {});

                                            ;
                                          }
                                        });
                                      }
                                    },
                                            isloading:
                                                provider.isloading == false
                                                    ? false
                                                    : true),
                                  ),

                            const SizedBox(
                              height: 25,
                            ),
                            SignupHelper().haveAccount(context),
                          ],
                        ),
                      ),
                    )
                    // }
                    // }),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}

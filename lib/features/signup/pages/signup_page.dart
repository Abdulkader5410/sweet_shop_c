import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/utilities/pass_cubit.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/home/page/home_page.dart';
import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_cubit.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_state.dart';
import 'package:sweet_shop_c/main.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  Pass passCuibt = Pass();
  late String phoneNumber;

  //this variables to animte title
  String _displayText = "";
  String text = AppLocale.get(AppLocale.titleSignup);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300));
    _startTyping();
  }

  @override
  void dispose() {
    _timer!.cancel();

    context.read<SignupCubit>().nameController.dispose();
    context.read<SignupCubit>().emailController.dispose();
    context.read<SignupCubit>().passController.dispose();
    context.read<SignupCubit>().phoneNumber = "";

    super.dispose();
  }

  //this fun to typnig title with animation
  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 125), (timer) {
      if (!mounted) return;
      setState(() {
        if (_displayText.length < text.length) {
          _displayText += text[_displayText.length];
        } else if (_displayText.length == text.length) {
          _fadeOp();
        } else {
          _timer!.cancel();
        }
      });
    });
  }

  //this variable to apply fade animtiion on screen
  double _op = 0;

  //this fun to apply fade animtiion on screen
  void _fadeOp() {
    Future.delayed(
      const Duration(milliseconds: 400),
      () {
        if (!mounted) return;
        setState(() {
          _op = 1;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: localization.currentLocale!.languageCode.toString() == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          toolbarHeight: 50,
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
        ),
        body: BlocConsumer<SignupCubit, SignupState>(
          listener: (context, state) {
            if (state is SignupSuccess) {
              ShowSnakBar().MessageSnakBar(
                  context: context,
                  message: AppLocale.get(AppLocale.signupSuccess));

              Future.delayed(const Duration(milliseconds: 700), () {
                if (mounted) {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ));
                }
              });
            } else if (state is SignupFailure) {
              ShowSnakBar()
                  .MessageSnakBar(context: context, message: state.errMsg);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
                child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Text(
                    _displayText,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  AnimatedOpacity(
                    duration: const Duration(seconds: 1),
                    opacity: _op,
                    child: Column(
                      children: [
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width / 1.6,
                          child: Text(
                            AppLocale.get(AppLocale.subTitleSignup),
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium!
                                .copyWith(color: greyColor),
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),

                        Form(
                            key: context.read<SignupCubit>().sigupForm,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  SizedBox(
                                      height: 80,
                                      child: TextFormField(
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        onSaved: (val) {},
                                        validator: (value) {
                                          if (value!.length < 3) {
                                            AppLocale.get(AppLocale.waringName);
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<SignupCubit>()
                                            .nameController,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium,
                                        cursorColor: primaryColor,
                                        cursorHeight: 25,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        decoration: InputDecoration(
                                          errorStyle: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                  color: Colors.red.shade700),
                                          hintText:
                                              AppLocale.get(AppLocale.name),
                                          hintStyle: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(color: greyColor),
                                          prefixIcon: const Padding(
                                            padding: EdgeInsets.only(
                                                left: 15, right: 15),
                                            child: Icon(
                                              Icons.person_outline_rounded,
                                              color: primaryColor,
                                            ),
                                          ),
                                        ),
                                      )),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  SizedBox(
                                      height: 80,
                                      child: TextFormField(
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        onSaved: (value) {},
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return AppLocale.get(
                                                AppLocale.waringEmail);
                                          } else if (!emailRegExp
                                              .hasMatch(value)) {
                                            return AppLocale.get(
                                                AppLocale.notTrueEmail);
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<SignupCubit>()
                                            .emailController,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium,
                                        cursorColor: primaryColor,
                                        cursorHeight: 25,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        decoration: InputDecoration(
                                          errorStyle: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                  color: Colors.red.shade700),
                                          focusColor: primaryColor,
                                          hintText:
                                              AppLocale.get(AppLocale.email),
                                          hintStyle: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(color: greyColor),
                                          prefixIcon: const Padding(
                                            padding: EdgeInsets.only(
                                                left: 15, right: 15),
                                            child: Icon(
                                              Icons.email_outlined,
                                              color: primaryColor,
                                            ),
                                          ),
                                        ),
                                      )),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  SizedBox(
                                    width: MediaQuery.sizeOf(context).width,
                                    height: 75,
                                    child: IntlPhoneField(
                                      flagsButtonPadding: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium,
                                      validator: (phone) {
                                        return null;
                                      },
                                      onSaved: (value) {},
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      cursorColor: primaryColor,
                                      dropdownIconPosition:
                                          IconPosition.trailing,
                                      decoration: InputDecoration(
                                        errorStyle: Theme.of(context)
                                            .textTheme
                                            .displaySmall!
                                            .copyWith(color: Colors.red),
                                        focusColor: primaryColor,
                                        hintText:
                                            AppLocale.get(AppLocale.phone),
                                        hintStyle: Theme.of(context)
                                            .textTheme
                                            .displayMedium!
                                            .copyWith(color: greyColor),
                                      ),
                                      initialCountryCode: "SY",
                                      onChanged: (phone) {
                                        print(phone);
                                        context
                                                .read<SignupCubit>()
                                                .phoneNumber =
                                            phone.countryCode + phone.number;
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  BlocBuilder<Pass, bool>(
                                    bloc: passCuibt,
                                    builder: (context, state) {
                                      return SizedBox(
                                          height: 80,
                                          child: TextFormField(
                                            autovalidateMode: AutovalidateMode
                                                .onUserInteraction,
                                            onSaved: (val) {},
                                            validator: (value) {
                                              if (value!.length < 8) {
                                                return AppLocale.get(
                                                    AppLocale.waringPass);
                                              }
                                              return null;
                                            },
                                            obscureText: state,
                                            controller: context
                                                .read<SignupCubit>()
                                                .passController,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium,
                                            cursorColor: primaryColor,
                                            cursorHeight: 25,
                                            textAlignVertical:
                                                TextAlignVertical.center,
                                            decoration: InputDecoration(
                                              errorStyle: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                      color:
                                                          Colors.red.shade700),
                                              focusColor: primaryColor,
                                              hintText: AppLocale.get(
                                                  AppLocale.password),
                                              hintStyle: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium!
                                                  .copyWith(color: greyColor),
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  passCuibt.togglePass();
                                                },
                                                icon: Icon(
                                                    size: 20,
                                                    color: primaryColor,
                                                    state
                                                        ? Icons
                                                            .visibility_outlined
                                                        : Icons
                                                            .visibility_off_outlined),
                                              ),
                                              prefixIcon: const Padding(
                                                padding: EdgeInsets.only(
                                                    left: 15, right: 15),
                                                child: Icon(
                                                  Icons.password_rounded,
                                                  color: primaryColor,
                                                ),
                                              ),
                                            ),
                                          ));
                                    },
                                  ),
                                ],
                              ),
                            )),

                        // const Text("First Name"),
                        const SizedBox(
                          height: 40,
                        ),
                        SizedBox(
                            height: 55,
                            width: MediaQuery.sizeOf(context).width,
                            child: ElevatedButton(
                              style: const ButtonStyle(
                                  shape: MaterialStatePropertyAll(
                                      RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(12)))),
                                  backgroundColor:
                                      MaterialStatePropertyAll(primaryColor)),
                              onPressed: () async {
                                context.read<SignupCubit>().signup();
                              },
                              child: BlocBuilder<SignupCubit, SignupState>(
                                builder: (context, state) {
                                  if (state is SignupLoading) {
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.black,
                                        strokeWidth: 2,
                                      ),
                                    );
                                  }
                                  return Text(
                                    AppLocale.get(AppLocale.signup),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(color: lightColor),
                                  );
                                },
                              ),
                            )),

                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(AppLocale.get(AppLocale.haveAccount),
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(color: greyColor)),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SigninPage(),
                                    ));
                              },
                              child: Text(AppLocale.get(AppLocale.signin),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium!
                                      .copyWith(
                                          decorationColor: primaryColor,
                                          color: primaryColor,
                                          decoration:
                                              TextDecoration.underline)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ));
          },
        ),
      ),
    );
  }
}

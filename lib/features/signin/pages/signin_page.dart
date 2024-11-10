import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/utilities/pass_cubit.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/home/page/home_page.dart';
import 'package:sweet_shop_c/features/signin/cubit/signin%20cubit/signin_cubit.dart';
import 'package:sweet_shop_c/features/signin/cubit/signin%20cubit/signin_state.dart';
import 'package:sweet_shop_c/main.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  Pass passCuibt = Pass();
  late String phoneNumber;

  //this variables to animte title
  String _displayText = "";
  String text = localization.currentLocale!.languageCode.toString() == 'ar'
      ? AppLocale.ar['titleSignin']
      : AppLocale.en['titleSignin'];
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
      const Duration(seconds: 1),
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
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          toolbarHeight: 50,
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: IconButton(
              onPressed: () {
                localization.translate('ar');
              },
              icon: const Icon(Icons.arrow_back_rounded)),
        ),
        body: BlocConsumer<SigninCubit, SigninState>(
          listener: (context, state) {
            if (state is SigninSuccess) {
              ShowSnakBar().MessageSnakBar(
                context: context,
                message:
                    localization.currentLocale!.languageCode.toString() == 'ar'
                        ? AppLocale.ar['signinSuccess']
                        : AppLocale.en['signniSuccess'],
              );

              Future.delayed(const Duration(milliseconds: 700), () {
                if (mounted) {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ));
                }
              });
            } else if (state is SigninFailure) {
              ShowSnakBar().ErrorSnakBar(
                  context: context, message: state.errMsg.toString());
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
                              localization.currentLocale!.languageCode
                                          .toString() ==
                                      'ar'
                                  ? AppLocale.ar['subTitleSignin']
                                  : AppLocale.en['subTitleSignin'],
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium!
                                  .copyWith(color: greyColor)),
                        ),
                        const SizedBox(
                          height: 80,
                        ),

                        Form(
                            key: context.read<SigninCubit>().siginForm,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  SizedBox(
                                      height: 80,
                                      child: TextFormField(
                                        enableSuggestions: true,
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        onSaved: (value) {},
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return localization.currentLocale!
                                                        .languageCode
                                                        .toString() ==
                                                    'ar'
                                                ? AppLocale.ar['waringEmail']
                                                : AppLocale.en['waringEmail'];
                                          } else if (!emailRegExp
                                              .hasMatch(value)) {
                                            return localization.currentLocale!
                                                        .languageCode
                                                        .toString() ==
                                                    'ar'
                                                ? AppLocale.ar['notTrueEmail']
                                                : AppLocale.en['notTrueEmail'];
                                          }
                                          return null;
                                        },
                                        textDirection: TextDirection.rtl,
                                        controller: context
                                            .read<SigninCubit>()
                                            .emailController,
                                        cursorHeight: 25,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        decoration: InputDecoration(
                                          hintText: localization.currentLocale!
                                                      .languageCode
                                                      .toString() ==
                                                  'ar'
                                              ? AppLocale.ar['email']
                                              : AppLocale.en['email'],
                                          hintStyle: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(color: greyColor),
                                          iconColor: primaryColor,
                                          prefixIcon: const Padding(
                                            padding: EdgeInsets.only(
                                                right: 15, left: 15),
                                            child: Icon(
                                              Icons.email_outlined,
                                              color: primaryColor,
                                            ),
                                          ),
                                        ),
                                      )),
                                  const SizedBox(
                                    height: 25,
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
                                                return localization
                                                            .currentLocale!
                                                            .languageCode
                                                            .toString() ==
                                                        'ar'
                                                    ? AppLocale.ar['waringPass']
                                                    : AppLocale
                                                        .en['waringPass'];
                                              }
                                              return null;
                                            },
                                            obscureText: state,
                                            controller: context
                                                .read<SigninCubit>()
                                                .passController,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium,
                                            cursorColor: primaryColor,
                                            cursorHeight: 25,
                                            textAlignVertical:
                                                TextAlignVertical.center,
                                            textDirection: TextDirection.rtl,
                                            decoration: InputDecoration(
                                              errorStyle: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                    color: Colors.red.shade700,
                                                  ),
                                              hintText: localization
                                                          .currentLocale!
                                                          .languageCode ==
                                                      'ar'
                                                  ? AppLocale.ar['password']
                                                  : AppLocale.en['password'],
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
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Align(
                                      alignment: localization.currentLocale
                                                  .toString() ==
                                              'ar'
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Text(
                                        localization.currentLocale!
                                                    .languageCode ==
                                                'ar'
                                            ? AppLocale.ar['forgotPass']
                                            : AppLocale.en['forgotPass'],
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall!
                                            .copyWith(
                                                color: greyColor,
                                                decoration:
                                                    TextDecoration.underline),
                                      ))
                                ],
                              ),
                            )),

                        // const Text("First Name"),
                        const SizedBox(
                          height: 80,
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
                                context.read<SigninCubit>().signin();
                              },
                              child: BlocBuilder<SigninCubit, SigninState>(
                                builder: (context, state) {
                                  if (state is SigninLoading) {
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.black,
                                        strokeWidth: 2,
                                      ),
                                    );
                                  }
                                  return Text(
                                    localization.currentLocale!.languageCode ==
                                            'ar'
                                        ? AppLocale.ar['signin']
                                        : AppLocale.en['signin'],
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(color: lightColor),
                                  );
                                },
                              ),
                            )),

                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                            localization.currentLocale!.languageCode == 'ar'
                                ? "________  ${AppLocale.ar['or']}  ________"
                                : "________  ${AppLocale.en['or']}  ________",
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: greyColor)),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                padding: const EdgeInsets.all(2),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                    border: Border.all(color: lightColor),
                                    borderRadius: BorderRadius.circular(24)),
                                child: Image.asset(
                                    width: 30, "assets/images/img_face.png")),
                            const SizedBox(
                              width: 50,
                            ),
                            Container(
                                padding: const EdgeInsets.all(2),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                    border: Border.all(color: lightColor),
                                    borderRadius: BorderRadius.circular(24)),
                                child: Image.asset(
                                    width: 30, "assets/images/img_go.png")),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              localization.currentLocale!.languageCode == 'ar'
                                  ? AppLocale.ar['notHaveAccount']
                                  : AppLocale.en['notHaveAccount'],
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium!
                                  .copyWith(color: greyColor),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                localization.currentLocale!.languageCode == 'ar'
                                    ? AppLocale.ar['signup']
                                    : AppLocale.en['signup'],
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(
                                        color: primaryColor,
                                        decoration: TextDecoration.underline,
                                        decorationColor: primaryColor),
                              ),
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

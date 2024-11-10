import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/profile/cubit/profile%20cubit/profile_cubit.dart';
import 'package:sweet_shop_c/features/profile/cubit/profile%20cubit/profile_state.dart';
import 'package:sweet_shop_c/main.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  double op = 0;
  bool isEdited = false;

  @override
  void initState() {
    super.initState();
    if (!isEdited) {
      context.read<ProfileCubit>().getProfile();
    }
  }

  void _fadeOp() {
    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        setState(() {
          op = 1;
        });
      },
    );
  }

  void _unFadeOp() {
    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        setState(() {
          op = 0;
        });
      },
    );
  }

  bool isReadOnly = true;

  Future<void> checkPermission() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.photos,
    ].request();
    if (!(statuses[Permission.camera] != PermissionStatus.granted ||
        statuses[Permission.phone] != PermissionStatus.granted)) {
      ShowSnakBar()
          .ErrorSnakBar(context: context, message: "Permission denied");
    } else {
      pickedImageFromGallery();
    }
  }

  File? currImage;
  pickedImageFromGallery() async {
    try {
      final pickedImage =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        setState(() {
          currImage = File(pickedImage.path);
        });
      }

      print("pickedImage ${pickedImage!.path}");
    } catch (ex) {
      ShowSnakBar()
          .ErrorSnakBar(context: context, message: "لم يتم اختيار صورة");
    }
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
          automaticallyImplyLeading: false,
          title: Text(
              localization.currentLocale!.languageCode == 'ar'
                  ? AppLocale.ar['profile']
                  : AppLocale.en['profile'],
              style: Theme.of(context).textTheme.titleMedium),
          actions: [
            IconButton(
                onPressed: () {
                  setState(() {
                    if (isReadOnly) {
                      isReadOnly = false;
                      _fadeOp();
                    } else {
                      isReadOnly = true;
                      _unFadeOp();
                    }
                  });
                },
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 25,
                )),
            const SizedBox(
              width: 10,
            ),
          ],
        ),
        body: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: darkColor,
                  strokeWidth: 1,
                ),
              );
            } else if (state is ProfileFailure) {
              return Center(
                child: Text("Unexpected error ouccured !",
                    style: Theme.of(context).textTheme.displayLarge),
              );
            } else if (state is ProfileLoaded) {
              return Container(
                  padding: const EdgeInsets.only(
                      bottom: 16, left: 16, right: 16, top: 22),
                  child: SingleChildScrollView(
                    child: Form(
                      key: context.read<ProfileCubit>().proForm,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            width: 160,
                            height: 160,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  left: 0,
                                  child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: const BoxDecoration(),
                                      width: 160,
                                      height: 160,
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(500),
                                        child: Container(
                                            child: currImage != null
                                                ? Image.file(
                                                    File(currImage!.path),
                                                    fit: BoxFit.cover,
                                                  )
                                                : Image.asset(
                                                    "assets/images/profile_photo.jpg")),
                                      )),
                                ),
                                Positioned(
                                  bottom: 5,
                                  right: 5,
                                  child: CircleAvatar(
                                    backgroundColor: lightColor,
                                    child: IconButton(
                                        onPressed: () {
                                          checkPermission();
                                        },
                                        icon: Icon(
                                          Icons.edit,
                                          color: isReadOnly
                                              ? lightColor
                                              : darkColor,
                                        )),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          Container(
                              height: 80,
                              decoration: BoxDecoration(
                                  color: darkPrimaryColor,
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['name']
                                      : AppLocale.en['name'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 40,
                                      child: TextFormField(
                                        textAlignVertical:
                                            TextAlignVertical.bottom,
                                        onSaved: (val) {},
                                        validator: (value) {
                                          if (value!.length < 3) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['waringName']
                                                : AppLocale.en['waringName'];
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<ProfileCubit>()
                                            .nameCon,
                                        readOnly: isReadOnly,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                        decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    : greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText:
                                                state.profileModel.doc.name),
                                      ),
                                    ),
                                  ),
                                ),
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.person_outline,
                                        color: primaryColor,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                              height: 80,
                              decoration: BoxDecoration(
                                  color: darkPrimaryColor,
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.email_outlined,
                                        color: primaryColor,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['email']
                                      : AppLocale.en['email'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 30,
                                      child: TextFormField(
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                        onSaved: (value) {},
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['waringEmail']
                                                : AppLocale.en['waringEmail'];
                                          } else if (!emailRegExp
                                              .hasMatch(value)) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['notTrueEmail']
                                                : AppLocale.en['notTrueEmail'];
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<ProfileCubit>()
                                            .emailCon,
                                        readOnly: isReadOnly,
                                        textAlignVertical:
                                            TextAlignVertical.bottom,
                                        decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    : greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText:
                                                state.profileModel.doc.email),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                              height: 80,
                              decoration: BoxDecoration(
                                  color: darkPrimaryColor,
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.phone_outlined,
                                        color: primaryColor,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['phone']
                                      : AppLocale.en['phone'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 30,
                                      child: TextFormField(
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                        controller: context
                                            .read<ProfileCubit>()
                                            .phoneCon,
                                        readOnly: isReadOnly,
                                        textAlignVertical:
                                            TextAlignVertical.bottom,
                                        decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    : greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText:
                                                state.profileModel.doc.phone),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 50,
                          ),
                          // Container(
                          //   decoration: BoxDecoration(
                          //       color: darkColor.withOpacity(0.1),
                          //       borderRadius: BorderRadius.circular(12)),
                          //   child: ExpansionTile(
                          //     childrenPadding:
                          //         const EdgeInsets.symmetric(horizontal: 10),
                          //     iconColor: primaryColor,
                          //     shape: InputBorder.none,
                          //     backgroundColor: Colors.transparent,
                          //     title: Row(
                          //       mainAxisAlignment: MainAxisAlignment.start,
                          //       children: [
                          //         const Icon(
                          //           Icons.password_outlined,
                          //           color: primaryColor,
                          //
                          //         ),
                          //         const SizedBox(
                          //           width: 10,
                          //         ),
                          //         Container(
                          //           color: darkColor,
                          //           width: 1,
                          //           height: 55,
                          //         ),
                          //         const SizedBox(
                          //           width: 20,
                          //         ),
                          //         Text(
                          //           "Password",
                          //           style:
                          //               Theme.of(context).textTheme.displayLarge,
                          //         ),
                          //       ],
                          //     ),
                          //     children: [
                          //       Row(
                          //         mainAxisAlignment:
                          //             MainAxisAlignment.spaceAround,
                          //         children: [
                          //           Text(
                          //             "Current Password",
                          //             style: Theme.of(context)
                          //                 .textTheme
                          //                 .displayMedium,
                          //           ),
                          //           const SizedBox(
                          //             width: 20,
                          //           ),
                          //           Expanded(
                          //             child: TextFormField(
                          //               controller: context
                          //                   .read<ProfileCubit>()
                          //                   .currPassCon,
                          //               style: Theme.of(context)
                          //                   .textTheme
                          //                   .displayMedium,
                          //               readOnly: isReadOnly,
                          //               decoration: InputDecoration(
                          //                   border: InputBorder.none,
                          //                   hintStyle: TextStyle(
                          //                       color: isReadOnly
                          //                           ? greyColor
                          //                           : darkColor,
                          //                       fontSize: 16,
                          //                       fontWeight: FontWeight.w400),
                          //                   hintText: "********"),
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //       const Divider(
                          //         color: darkColor,
                          //       ),
                          //       Row(
                          //         mainAxisAlignment:
                          //             MainAxisAlignment.spaceAround,
                          //         children: [
                          //           Text(
                          //             "New Password",
                          //             style: Theme.of(context)
                          //                 .textTheme
                          //                 .displayMedium,
                          //           ),
                          //           const SizedBox(
                          //             width: 20,
                          //           ),
                          //           Expanded(
                          //             child: TextFormField(
                          //               controller: context
                          //                   .read<ProfileCubit>()
                          //                   .newPassCon,
                          //               style: Theme.of(context)
                          //                   .textTheme
                          //                   .displayMedium,
                          //               readOnly: isReadOnly,
                          //               decoration: InputDecoration(
                          //                   border: InputBorder.none,
                          //                   hintStyle: TextStyle(
                          //                       color: isReadOnly
                          //                           ? greyColor
                          //                           : darkColor,
                          //                       fontSize: 16,
                          //                       fontWeight: FontWeight.w400),
                          //                   hintText: "*********"),
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // const SizedBox(
                          //   height: 50,
                          // ),
                          isReadOnly
                              ? const SizedBox()
                              : AnimatedOpacity(
                                  duration: const Duration(seconds: 1),
                                  opacity: op,
                                  child: SizedBox(
                                      height: 50,
                                      width: MediaQuery.sizeOf(context).width,
                                      child: ElevatedButton(
                                        style: const ButtonStyle(
                                            shape: MaterialStatePropertyAll(
                                                RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                12)))),
                                            backgroundColor:
                                                MaterialStatePropertyAll(
                                                    primaryColor)),
                                        onPressed: () async {
                                          context
                                              .read<ProfileCubit>()
                                              .updateProfile();

                                          // if (context
                                          //         .read<ProfileCubit>()
                                          //         .currPassCon
                                          //         .text
                                          //         .isNotEmpty &&
                                          //     context
                                          //         .read<ProfileCubit>()
                                          //         .newPassCon
                                          //         .text
                                          //         .isNotEmpty) {
                                          //   context
                                          //       .read<ProfileCubit>()
                                          //       .updatePassword();
                                          // }
                                        },
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  'ar'
                                              ? AppLocale.ar['save']
                                              : AppLocale.en['save'],
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayLarge!
                                              .copyWith(color: lightColor),
                                        ),
                                      )),
                                ),
                        ],
                      ),
                    ),
                  ));
            } else if (state is ProfileUpdated) {
              return Container(
                  padding: const EdgeInsets.only(
                      bottom: 16, left: 16, right: 16, top: 22),
                  child: SingleChildScrollView(
                    child: Form(
                      key: context.read<ProfileCubit>().proForm,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(),
                              width: 160,
                              height: 160,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(500),
                                child: Container(
                                    child: Image.asset(
                                        "assets/images/profile_photo.jpg")),
                              )),
                          const SizedBox(
                            height: 50,
                          ),
                          Container(
                              height: 70,
                              decoration: BoxDecoration(
                                  color: darkColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['name']
                                      : AppLocale.en['name'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 30,
                                      child: TextFormField(
                                        onSaved: (val) {},
                                        validator: (value) {
                                          if (value!.length < 3) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['waringName']
                                                : AppLocale.en['waringName'];
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<ProfileCubit>()
                                            .nameCon,
                                        readOnly: isReadOnly,
                                        decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    : greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText: state
                                                .proResModel.data.pro.name),
                                      ),
                                    ),
                                  ),
                                ),
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.person_outline,
                                        color: primaryColor,
                                        size: 25,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                              decoration: BoxDecoration(
                                  color: darkColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.email_outlined,
                                        color: primaryColor,
                                        size: 25,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['email']
                                      : AppLocale.en['email'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 30,
                                      child: TextFormField(
                                        onSaved: (value) {},
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['waringEmail']
                                                : AppLocale.en['waringEmail'];
                                          } else if (!emailRegExp
                                              .hasMatch(value)) {
                                            return localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? AppLocale.ar['notTrueEmail']
                                                : AppLocale.en['notTrueEmail'];
                                          }
                                          return null;
                                        },
                                        controller: context
                                            .read<ProfileCubit>()
                                            .emailCon,
                                        readOnly: isReadOnly,
                                        decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    :greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText: state
                                                .proResModel.data.pro.email),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                              height: 70,
                              decoration: BoxDecoration(
                                  color: darkColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: const SizedBox(
                                  width: 50,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(
                                        Icons.phone_outlined,
                                        color: primaryColor,
                                        size: 25,
                                      ),
                                      VerticalDivider(
                                        thickness: 1,
                                        color: darkColor,
                                      )
                                    ],
                                  ),
                                ),
                                title: Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? AppLocale.ar['phone']
                                      : AppLocale.en['phone'],
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                subtitle: GestureDetector(
                                  onTap: () {},
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 30,
                                      child: TextFormField(
                                        controller: context
                                            .read<ProfileCubit>()
                                            .phoneCon,
                                        readOnly: isReadOnly,
                                        decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintStyle: TextStyle(
                                                color: isReadOnly
                                                    ? lightColor
                                                    : greyColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                            hintText: state
                                                .proResModel.data.pro.phone),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 50,
                          ),
                          isReadOnly
                              ? const SizedBox()
                              : AnimatedOpacity(
                                  duration: const Duration(seconds: 1),
                                  opacity: op,
                                  child: SizedBox(
                                      height: 50,
                                      width: MediaQuery.sizeOf(context).width,
                                      child: ElevatedButton(
                                        style: const ButtonStyle(
                                            shape: MaterialStatePropertyAll(
                                                RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                12)))),
                                            backgroundColor:
                                                MaterialStatePropertyAll(
                                                    primaryColor)),
                                        onPressed: () async {
                                          context
                                              .read<ProfileCubit>()
                                              .updateProfile();
                                          isEdited = true;
                                          isReadOnly = true;
                                          // if (context
                                          //         .read<ProfileCubit>()
                                          //         .currPassCon
                                          //         .text
                                          //         .isNotEmpty &&
                                          //     context
                                          //         .read<ProfileCubit>()
                                          //         .newPassCon
                                          //         .text
                                          //         .isNotEmpty) {
                                          //   context
                                          //       .read<ProfileCubit>()
                                          //       .updatePassword();
                                          // }
                                        },
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  'ar'
                                              ? AppLocale.ar['save']
                                              : AppLocale.en['save'],
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayLarge!
                                              .copyWith(color: lightColor),
                                        ),
                                      )),
                                ),
                        ],
                      ),
                    ),
                  ));
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}

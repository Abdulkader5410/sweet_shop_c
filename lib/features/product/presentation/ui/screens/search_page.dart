import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/search%20cubit/search_cubit.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/product_details_page.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/widgets/product_widget.dart';
import 'package:sweet_shop_c/main.dart';

class SearchPage extends StatefulWidget {
  final String word;
  const SearchPage({super.key, required this.word});

  @override
  State<SearchPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);

    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: true,
          backgroundColor: Theme.of(context).brightness == Brightness.dark
              ? darkPrimaryColor
              : lightColor,
          title: Text(
            "نتيجة بحثك حول ${widget.word}",
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        body: Container(
          margin: const EdgeInsets.all(32),
          child:
              BlocBuilder<SearchCubit, SearchState>(builder: (context, state) {
            if (state is SearchSuccess) {
              // if (state.sear.isEmpty) {
              //   return Center(
              //     child: Text(
              //       "لا توجد ننتيجة مطابقة لبحثك",
              //       style: Theme.of(context).textTheme.displayLarge,
              //     ),
              //   );
              // }
              return Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: state.sear.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                      DetailsPage(
                                    image: state.sear[index]['image'],
                                    idProd: state.sear[index]['_id'],
                                    idOfCateg: state.sear[index]['categurie'],
                                    introAnimation: animation,
                                    rating: state.sear[index]['ratingsAverage'],
                                  ),
                                ));
                          },
                          child: prodWidget(
                            image: state.sear[index]['image'],
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? state.sear[index]['name']['ar']
                                    : state.sear[index]['name']['en'],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            } else if (state is SearchLoading) {
              return const Center(
                  child: CircularProgressIndicator(
                strokeWidth: 1,
                color: darkPrimaryColor,
              ));
            } else if (state is SearchFailure) {
              return Text(state.errMsg);
            } else {
              return const CircularProgressIndicator(
                color: darkPrimaryColor,
                strokeWidth: 10,
              );
            }
          }),
        ),
      ),
    );
  }
}







// [
//     {
//         "name": {
//             "ar": "كيك",
//             "en": "cacke"
//         },
//         "description": {
//             "ar": "الكيك يعتبر صنف شهير من الحلويات الغربية المفضل لدى معظم الناس",
//             "en": "cacke is a best category in a east sweet"
//         },
//         "flavor": {
//             "ar": "شوكولا",
//             "en": "chocla"
//         },
//         "_id": "68b69542416d2f7ea1e73b2e",
//         "categurie": "68b691770d671db14225b2c9",
//         "image": "https://res.cloudinary.com/drm0dfbp5/image/upload/v1756796226/product/fjxxzkkc33ytpjusbyy6.jpg",
//         "model": "/public/img/users/user-1730800656373.png",
//         "size": [
//             {
//                 "_id": "68b69542416d2f7ea1e73b2f",
//                 "en": "medium",
//                 "ar": "وسط",
//                 "price": 800
//             }
//         ],
//         "ratingsAverage": 2,
//         "ratingsQuantity": 0,
//         "createdAt": "2025-09-02T06:57:06.589Z",
//         "updatedAt": "2025-09-04T10:20:04.712Z",
//         "__v": 0
//     }
// ]
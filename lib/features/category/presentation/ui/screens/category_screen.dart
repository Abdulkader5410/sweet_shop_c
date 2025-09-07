import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/search%20cubit/search_cubit.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/top%20prod%20bloc/top_prod_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/widgets/category_widget.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/widgets/top_rating_widget.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/product_details_page.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/products_screen.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/search_page.dart';
import 'package:sweet_shop_c/main.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage>
    with SingleTickerProviderStateMixin {
  List<String> imagesSearch = [];
  List<String> namesSearch = [];
  bool isSearching = false, isLoadedCateg = false;

  late final PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    _controller =
        PageController(viewportFraction: 0.7, initialPage: _currentPage);
    _controller.addListener(_changePage);

    context.read<CategBloc>().add(GetCategEvent());
    context.read<TopProdBloc>().add(GetTopProdEvent());
  }

  void _changePage() {
    setState(() {
      _currentPage = _controller.page!.round();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_changePage);
    _controller.dispose();
    super.dispose();
  }

  bool isCon = true;
  String? idCateg;
  String? nameCateg;

  Future<void> isConnected() async {
    Networkinfo networkinfo =
        NetworkinfoImpl(netCheck: InternetConnectionChecker.createInstance());
    if (await networkinfo.isConnected == true) {
      isCon = true;
    } else {
      isCon = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    isConnected();

    print("INTERNET  >>>>>> ${isCon}");

    mediaQuery = MediaQuery.sizeOf(context);

    return Directionality(
      textDirection: localization.currentLocale!.languageCode == "ar"
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          title: Text(
            "${AppLocale.get(AppLocale.hi)} 👋   ${sharedPreferences.getString("name").toString()}",
            style: Theme.of(context)
                .textTheme
                .titleSmall!
                .copyWith(fontWeight: FontWeight.w100, fontSize: 18),
          ),
          actions: [
            IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(Icons.menu_outlined))
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: ListView(children: [
            SizedBox(
              height: mediaQuery.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                mainAxisSize: MainAxisSize.max,
                children: [
                  categWidget(),
                  topRate(),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget categWidget() {
    return BlocBuilder<CategBloc, CategState>(builder: (context, state) {
      // states of categories
      if (state is LoadedCategState) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24, top: 8),
                child: SizedBox(
                  height: 50,
                  child: TextFormField(
                    // onChanged: (value) {
                    //   if (value.isEmpty) {
                    //     setState(() {
                    //       imagesSearch.clear();
                    //       namesSearch.clear();
                    //       namesSearch = [];
                    //       imagesSearch = [];
                    //       isSearching = false;
                    //     });
                    //   } else {
                    //     setState(() {
                    //       isSearching = true;
                    //     });
                    //     for (int i = 0; i < state.categs.length; i++) {
                    //       if (state.categs[i].name
                    //           .toLowerCase()
                    //           .contains(value.toLowerCase())) {
                    //         imagesSearch.add(getImage(state.categs[i].slug));
                    //         namesSearch.add(state.categs[i].name);
                    //       }
                    //     }
                    //   }
                    // },

                    controller: context.read<SearchCubit>().searchCon,
                    onSaved: (newValue) {
                      setState(() {
                        isSearching = true;
                      });
                    },
                    cursorColor: primaryColor,

                    decoration: InputDecoration(
                      prefixIcon: IconButton(
                          onPressed: () {
                            if (context
                                .read<SearchCubit>()
                                .searchCon
                                .text
                                .isEmpty) {
                              ShowSnakBar().MessageSnakBar(
                                  context: context,
                                  message: "لم تكتب شيء للبحث عنه");
                            } else {
                              context.read<SearchCubit>().search(
                                  context.read<SearchCubit>().searchCon.text);

                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SearchPage(
                                          word: context
                                              .read<SearchCubit>()
                                              .searchCon
                                              .text)));
                            }
                          },
                          icon: const Icon(Icons.search)),
                      hintText: AppLocale.get(AppLocale.searchingCateg),
                      hintStyle: Theme.of(context).textTheme.displaySmall!,
                    ),
                  ),
                ),
              ),
              Text(
                AppLocale.get(AppLocale.categories),
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(fontWeight: FontWeight.w100, fontSize: 18),
              ),
              const SizedBox(
                height: 12,
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.categs.results!,
                  itemBuilder: (context, index) {
                    idCateg = state.categs.doc![index].id;
                    nameCateg = localization.currentLocale!.languageCode == 'ar'
                        ? state.categs.doc![index].name['ar']
                        : state.categs.doc![index].name['en'];
                    return GestureDetector(
                      // onTap: () {
                      //   context.read<ProductsBloc>().add(
                      //       GetProductsEvent(name: state.categs[index].name));
                      //   Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (context) => const ProductsScreen(),
                      //       ));
                      // },
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductsPage(
                                  nameOfCateg: localization
                                              .currentLocale!.languageCode ==
                                          'ar'
                                      ? state.categs.doc![index].name['ar']
                                      : state.categs.doc![index].name['en'],
                                  idOfCateg: state.categs.doc![index].id,
                                ),
                              ));
                        },
                        child: CategoryWidget(
                          image: state.categs.doc![index].image,
                          name: localization.currentLocale!.languageCode == 'ar'
                              ? state.categs.doc![index].name['ar']
                              : state.categs.doc![index].name['en'],
                          isCon: isCon,
                          isSelected: true,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 16,
              ),
            ],
          ),
        );
      } else if (state is LoadingCategState) {
        return const Center(
            child: CircularProgressIndicator(
          strokeWidth: 1,
          color: Colors.black,
        ));
      } else if (state is ErrorCategState) {
        return Text(state.errMsg);
      } else {
        return const CircularProgressIndicator(
          color: darkPrimaryColor,
          strokeWidth: 1,
        );
      }
    });
  }

  Widget topRate() {
    return BlocBuilder<TopProdBloc, TopProdState>(
      builder: (context, state) {
        if (state is LoadingTopProdState) {
          return const Center(
              child: CircularProgressIndicator(
            color: darkPrimaryColor,
            strokeWidth: 1,
          ));
        } else if (state is LoadedTopProdState) {
          print("STATE ##### ${state.topProds.doc}");
          return Flexible(
            child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocale.get(AppLocale.topRating),
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w100, fontSize: 18),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  // Expanded(
                  //   child: ListView.builder(
                  //     scrollDirection: Axis.horizontal,
                  //     physics: const AlwaysScrollableScrollPhysics(),
                  //     addAutomaticKeepAlives: true,
                  //     shrinkWrap: true,
                  //     itemCount: state.topProds.results,
                  //     itemBuilder: (context, index) {
                  //       return GestureDetector(
                  //         onTap: () {
                  //           // context.read<ProductsBloc>().add(
                  //           // GetProductsEvent(name: state.categs[index].name));
                  //           Navigator.push(
                  //               context,
                  //               MaterialPageRoute(
                  //                 builder: (context) => ProdDetailsPage(
                  //                     idProd: state.topProds.doc![index].id,
                  //                     idOfCateg: idCateg!,
                  //                     nameOfCateg: nameCateg!),
                  //               ));
                  //         },
                  //         child: Padding(
                  //           padding: const EdgeInsets.all(12),
                  //           child: TopRatingWidget(
                  //             active: _currentPage == index,
                  //             image: state.topProds.doc![index].image,
                  //             name: localization.currentLocale!.languageCode ==
                  //                     'ar'
                  //                 ? state.topProds.doc![index].name['ar']
                  //                 : state.topProds.doc![index].name['en'],
                  //             rating: state.topProds.doc![index].ratingsAverage,
                  //             isCon: isCon,
                  //           ),
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // )

                  SizedBox(
                    height: 350,
                    child: PageView.builder(
                      physics: ClampingScrollPhysics(),
                      controller: _controller,
                      itemCount: state.topProds.results,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) {
                                  return DetailsPage(
                                    idProd: state.topProds.doc![index].id,
                                    idOfCateg: idCateg!,
                                    introAnimation: animation,
                                    image: state.topProds.doc![index].image,
                                    rating: state
                                        .topProds.doc![index].ratingsAverage,
                                  );
                                },
                                transitionDuration:
                                    const Duration(milliseconds: 500),
                              ),
                            );
                          },
                          child: TopRatingWidget(
                            desc: localization.currentLocale!.languageCode ==
                                    'ar'
                                ? state.topProds.doc![index].description['ar']
                                : state.topProds.doc![index].description['en'],
                            active: _currentPage == index,
                            image: state.topProds.doc![index].image,
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? state.topProds.doc![index].name['ar']
                                    : state.topProds.doc![index].name['en'],
                            rating: state.topProds.doc![index].ratingsAverage,
                            isCon: isCon,
                            size: state.topProds.doc![index].size,
                          ),
                        ),
                      ),
                      padEnds: false,
                    ),
                  ),
                ]),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}

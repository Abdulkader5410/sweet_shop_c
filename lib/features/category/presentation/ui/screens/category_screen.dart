import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/top%20prod%20bloc/top_prod_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/widgets/category_widget.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/widgets/top_rating_widget.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/products_screen.dart';
import 'package:sweet_shop_c/main.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<String> imagesSearch = [];
  List<String> namesSearch = [];
  bool isSearching = false, isLoadedCateg = false;

  @override
  void initState() {
    super.initState();
    context.read<CategBloc>().add(GetCategEvent());
    context.read<TopProdBloc>().add(GetTopProdEvent());
  }

  bool isCon = true;

  Future<void> isConnected() async {
    Networkinfo networkinfo =
        NetworkinfoImpl(netCheck: InternetConnectionChecker());
    if (await networkinfo.isConnected == true) {
      isCon = true;
    } else {
      isCon = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    isConnected();

    mediaQuery = MediaQuery.sizeOf(context);

    return Directionality(
      textDirection: localization.currentLocale!.languageCode == "ar"
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          leading: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                      width: 40, "assets/images/profile_photo.jpg")),
            ],
          ),
          title: Text(
            localization.currentLocale!.languageCode == "en"
                ? AppLocale.en['hi']
                : AppLocale.ar['hi'],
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.max,
            children: [
              categWidget(),

              topRate(),
              // BlocProvider(
              //   create: (context) =>
              //       context.read<CategBloc>()..add(GetCategEvent()),
              //   child: BlocBuilder<CategBloc, CategState>(
              //     builder: (context, state) {
              //       return BlocProvider(
              //         create: (context) =>
              //             context.read<TopProdBloc>()..add(GetTopProdEvent()),
              //         child: BlocBuilder<TopProdBloc, TopProdState>(
              //           builder: (context, state) {
              //             return
              //           },
              //         ),
              //       );
              //     },
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }

  Widget categWidget() {
    return BlocBuilder<CategBloc, CategState>(builder: (context, state) {
      // states of categories
      if (state is LoadedCategState) {
        return Column(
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
                  onSaved: (newValue) {
                    setState(() {
                      isSearching = true;
                    });
                  },
                  cursorColor: primaryColor,

                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.filter_list_outlined)),
                    prefixIcon: IconButton(
                        onPressed: () {}, icon: const Icon(Icons.search)),
                    hintText: localization.currentLocale!.languageCode == "en"
                        ? AppLocale.en['searching']
                        : AppLocale.ar['searching'],
                    hintStyle: Theme.of(context).textTheme.displaySmall!,
                  ),
                ),
              ),
            ),
            Text(
              localization.currentLocale!.languageCode == "en"
                  ? AppLocale.en['categories']
                  : AppLocale.ar['categories'],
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
                                nameOfCateg:
                                    localization.currentLocale!.languageCode ==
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
          color: darkColor,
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
            color: darkColor,
            strokeWidth: 1,
          ));
        } else if (state is LoadedTopProdState) {
          return Flexible(
            child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localization.currentLocale!.languageCode == "en"
                        ? AppLocale.en['topRating']
                        : AppLocale.ar['topRating'],
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w100, fontSize: 18),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Expanded(
                    child: GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      addAutomaticKeepAlives: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 0.75,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 28,
                              crossAxisCount: 2),
                      shrinkWrap: true,
                      itemCount: state.topProds.results!,
                      itemBuilder: (context, index) {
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
                          child: TopRatingWidget(
                            image: state.topProds.doc![index].image,
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? state.topProds.doc![index].name['ar']
                                    : state.topProds.doc![index].name['en'],
                            rating: state.topProds.doc![index].ratingsAverage,
                            price: state.topProds.doc![index].price['en'],
                            isCon: isCon,
                          ),
                        );
                      },
                    ),
                  )
                ]),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}

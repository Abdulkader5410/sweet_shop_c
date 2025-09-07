import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/product_details_page.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/widgets/product_widget.dart';
import 'package:sweet_shop_c/main.dart';

class ProductsPage extends StatefulWidget {
  final String nameOfCateg;
  final String idOfCateg;
  const ProductsPage(
      {super.key, required this.nameOfCateg, required this.idOfCateg});

  @override
  State<ProductsPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<ProductsPage> {
  late String n;
  late String i;

  List<String> imagesSearch = [];
  List<String> namesSearch = [];
  bool isSearching = false;

  @override
  void initState() {
    super.initState();

    n = widget.nameOfCateg;
    i = widget.idOfCateg;
    context.read<ProdBloc>().add(GetProEvent(id: i));
  }

  bool isCon = true;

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
    n = widget.nameOfCateg;
    i = widget.idOfCateg;
    context.read<ProdBloc>().add(GetProEvent(id: i));

    isConnected();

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
            n,
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        body: Container(
          margin: EdgeInsets.all(32),
          child: BlocBuilder<ProdBloc, ProdState>(builder: (context, state) {
            if (state is LoadedAllProdState) {
              return Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: state.prod.results!,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                      DetailsPage(
                                    image: state.prod.doc![index].image,
                                    idProd: state.prod.doc![index].id!,
                                    idOfCateg: i,
                                    introAnimation: animation,
                                    rating:
                                        state.prod.doc![index].ratingsAverage,
                                  ),
                                ));
                          },
                          child: prodWidget(
                            image: state.prod.doc![index].image!,
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? state.prod.doc![index].name['ar']!
                                    : state.prod.doc![index].name['en'],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            } else if (state is LoadingProdState) {
              return const Center(
                  child: CircularProgressIndicator(
                strokeWidth: 1,
                color: darkPrimaryColor,
              ));
            } else if (state is ErrorProdState) {
              return Text(state.errMsg);
            } else {
              return const CircularProgressIndicator(
                color: darkPrimaryColor,
                strokeWidth: 1,
              );
            }
          }),
        ),
      ),
    );
  }
}

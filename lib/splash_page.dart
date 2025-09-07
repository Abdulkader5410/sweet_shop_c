// import 'package:flutter/material.dart';
// import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
// import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';

// class SplashPage extends StatefulWidget {
//   const SplashPage({super.key});

//   @override
//   State<SplashPage> createState() => _SplashPageState();
// }

// class _SplashPageState extends State<SplashPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _con;
//   late Animation<double> _anim;

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();

//     _con =
//         AnimationController(vsync: this, duration: const Duration(seconds: 2))
//           ..repeat(
//             reverse: true,
//           );

//     _anim = Tween<double>(
//       begin: 1.1,
//       end: 1.3,
//     ).animate(CurvedAnimation(parent: _con, curve: Curves.ease));

//     Future.delayed(
//       Duration(seconds: 4),
//       () {
//         if (!mounted) return;
//         Navigator.pushReplacement(
//             context, MaterialPageRoute(builder: (context) => SigninPage()));
//       },
//     );
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     if (_con.isAnimating) {
//       _con.stop();
//     }
//     _con.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: TickerMode(
//           enabled: ModalRoute.of(context)?.isCurrent ?? true,
//           child: ScaleTransition(
//               scale: _anim,
//               child: RichText(
//                 text: TextSpan(children: [
//                   TextSpan(
//                     text: "Sweet",
//                     style: Theme.of(context)
//                         .textTheme
//                         .titleLarge!
//                         .copyWith(color: primaryColor),
//                   ),
//                   TextSpan(
//                     text: "ina",
//                     style: Theme.of(context)
//                         .textTheme
//                         .displayLarge!
//                         .copyWith(color: darkPrimaryColor),
//                   ),
//                 ]),
//               )),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _con;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();

    _con = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _anim = Tween<double>(
      begin: 1.1,
      end: 1.3,
    ).animate(
      CurvedAnimation(parent: _con, curve: Curves.ease),
    );

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return; // حماية من setState بعد dispose
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SigninPage()),
      );
    });
  }

  @override
  void dispose() {
    if (_con.isAnimating) {
      _con.stop();
    }
    _con.dispose();          // أولاً نتخلص من الكونترولر
    super.dispose();         // ✅ super.dispose لازم يكون آخر شيء
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TickerMode(
          enabled: ModalRoute.of(context)?.isCurrent ?? true,
          child: ScaleTransition(
            scale: _anim,
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Sweet",
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(color: primaryColor),
                  ),
                  TextSpan(
                    text: "ina",
                    style: Theme.of(context)
                        .textTheme
                        .displayLarge!
                        .copyWith(color: darkPrimaryColor),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

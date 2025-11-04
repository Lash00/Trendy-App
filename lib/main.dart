import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Btns/Btns.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/ui/cartUiScreen.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';
import 'package:lashin/Categories/ui/categoriesPage.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
import 'package:lashin/Login/ui/Sing_up.dart';
import 'package:lashin/Login/ui/forgetPass.dart';
import 'package:lashin/searchProducts/cubit/ProductIteamLoding_cubit.dart';
import 'package:lashin/searchProducts/logic/Api.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
import 'package:lashin/home/cubit/cubit.dart';
import 'package:lashin/home/logic/api.dart';
import 'package:lashin/home/ui/home_screen.dart';
import 'package:lashin/ui/start_screen.dart';
// import 'package:lashin/Start/ui/start_screen.dart';
import 'package:sizer/sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'splach_Screen/ui/SplachScreen.dart';
// import 'pages_signs/login.dart';
// import 'intro_pages/introScreen.dart';
import 'package:lashin/DataBase/Helper/dataBaseHelper.dart';
import 'package:lashin/DataBase/cubit/cubit.dart';
// lib/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> fetchData() async {
  try {
    var snapshot =
        await FirebaseFirestore.instance.collection('products').get();
    snapshot.docs.forEach((doc) {
      print(doc.data()); // البيانات هتظهر في الكونسل
    });
  } catch (e) {
    print("حدث خطأ أثناء الاتصال بـ Firestore: $e");
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseFirestore.instance.settings = Settings(persistenceEnabled: true);
  await fetchData();
  final localDatabase = LocalDataBase();
  runApp(
    MultiBlocProvider(
      providers: [
        // BlocProvider<CartCubit>(create: (context) => CartCubit()),
        BlocProvider<ProductCubit>(
          create: (context) => ProductCubit(GetProductData())..featchTheData(),
        ),
        BlocProvider(
          create: (context) => AuthCubit(),
        ),
        BlocProvider(
          create: (context) => CartIeatemCubit(GetIteamData())..featchTheData(),
        ),
        BlocProvider(
          create: (context) => ShoppingCubit(),
        ),
        // BlocProvider(
        //   create: (context) => FavoritesCubit(),
        // ),
        // BlocProvider(
        //   create: (context) => DbCubit(localDatabase)..loadCartItems("Cart"),
        // )
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          // home: ProductSdreenDart(),
          // home: Categoriespage(
          //   category: "women's clothing",
          //   apiNum: 0,
          // ),
          // home: SingUp(),
          // home: ForgetPass(),
          // home: CartPageScreen(
          //   id: 1,
          //   title: 'NIke Sneakers',
          //   imgUrl: 'assets/images/beautyCategoriesBakcGround.webp',
          //   price: 5500,
          //   description:
          //       'mohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamedmohamed',
          //   rates: 3.5,
          //   category: "men's clothing",
          // ),
          // home: MainBtnNavigation(),
          // home: HomeScreen(),
          // home: StartScreen(),
          home: SplachtPage(),
          // home: SingIn(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

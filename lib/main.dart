import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saut_ul_baltistan/core/approute.dart';
import 'package:saut_ul_baltistan/providers/f_p.dart';

import 'package:saut_ul_baltistan/providers/post_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),
        ChangeNotifierProvider(
          create: (_) {
            final fav = FavoriteProvider();
            fav.loadFavorites(); // 🔥 NOW WORKING
            return fav;
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}

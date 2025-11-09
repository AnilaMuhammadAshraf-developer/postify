import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:postify/providers/post_provider.dart';
import 'package:postify/routes/app_route_name.dart';
import 'package:postify/routes/app_router.dart';
import 'package:postify/utils/app_color.dart';
import 'package:postify/utils/app_string.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  runApp(
   MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),     
       
      ],
      child: const MyApp(),
    ),
  );
 
}


class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return  ScreenUtilInit(
      designSize: Size(375, 812), 
      minTextAdapt: true,       
      splitScreenMode: true,  
      builder: (context, child) {
       return  MaterialApp(
        navigatorKey: GlobalContext.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: AppString.appTitle,
      theme:ThemeData(
        scaffoldBackgroundColor: AppColor.appWhiteColor
      ),
      initialRoute: AppRouteName.HOME_SCREEN_ROUTE,
      onGenerateRoute: AppRouter.onGenerateRoute, 
     
      
     
      
    );

      },
       child: SizedBox(),
      
    );
    
  
  }
}

class GlobalContext {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static BuildContext? get context => navigatorKey.currentContext;
}

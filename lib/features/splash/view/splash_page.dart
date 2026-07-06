import 'package:flutter/material.dart';
import 'package:flutter_mvvm/core/routes/app_routes.dart';
import 'package:flutter_mvvm/features/splash/viewmodel/splash_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends ConsumerStatefulWidget{
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}


class _SplashPageState extends ConsumerState<SplashPage>{
  @override
 void initState(){
    super.initState();
    
    Future.microtask((){
        ref.read(splashViewModelProvider.notifier).initialize(onCompleted: (){
          if(mounted ){
            print("mounted");
            context.go(AppRoutes.home);
          }else{
            print("Not Mounted");
          }
        });
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: FlutterLogo(size: 120),
      ),
    );
  }

}
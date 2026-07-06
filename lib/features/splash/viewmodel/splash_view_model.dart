import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashViewModelProvider = NotifierProvider<SplashViewModel, void>(SplashViewModel.new);

class SplashViewModel extends Notifier<void>{
  @override
  void build() {
    // TODO: implement build
  }

  Future<void> initialize({
    required VoidCallback onCompleted
}) async{
    await Future.delayed(const Duration(seconds: 5));
    onCompleted();
  }
}
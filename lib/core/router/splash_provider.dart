import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashDoneNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setDone() => state = true;
}

final splashDoneProvider =
    NotifierProvider<SplashDoneNotifier, bool>(SplashDoneNotifier.new);
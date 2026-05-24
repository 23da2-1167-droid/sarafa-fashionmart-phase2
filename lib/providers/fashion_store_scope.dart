import 'package:flutter/widgets.dart';

import 'fashion_store.dart';

class FashionStoreScope extends InheritedNotifier<FashionStoreState> {
  const FashionStoreScope({super.key, required super.notifier, required super.child});

  static FashionStoreState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<FashionStoreScope>();
    assert(scope != null, 'FashionStoreScope not found in the widget tree.');
    return scope!.notifier!;
  }
}

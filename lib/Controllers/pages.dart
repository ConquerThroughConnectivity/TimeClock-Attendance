import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'pages.g.dart';

@riverpod
class PagesController extends _$PagesController {
  @override
  int build() => 0; // initial state = 0

  void setPage(int index) {
    state = index;
  }
}

@riverpod
class PageWidgetController extends _$PageWidgetController{
  @override
  // ignore: override_on_non_overriding_member
  PageController build(){
    return PageController(
      initialPage: 0,
      keepPage: true,
    );
  }

}

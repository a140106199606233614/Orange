import 'package:fl_clash/models/models.dart';
import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';
import 'context.dart';

mixin AutoDisposeNotifierMixin<T> on AutoDisposeNotifier<T> {
  set value(T value) {
    state = value;
  }

  @override
  bool updateShouldNotify(T previous, T next) {
    // 修复：移除 super.updateShouldNotify 调用，避免超类未实现该方法的报错
    // 使用基础的不等比较作为默认逻辑
    final res = previous != next;
    if (res) {
      onUpdate(next);
    }
    return res;
  }

  void onUpdate(T value) {}
}

mixin PageMixin<T extends StatefulWidget> on State<T> {
  @override
  void onPageShow() {
    initPageState();
  }

  void initPageState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final commonScaffoldState = context.commonScaffoldState;
      commonScaffoldState?.actions = actions;
      commonScaffoldState?.floatingActionButton = floatingActionButton;
      commonScaffoldState?.onKeywordsUpdate = onKeywordsUpdate;
      commonScaffoldState?.leading = leading;
      commonScaffoldState?.updateSearchState(
        (_) => onSearch != null
            ? AppBarSearchState(
                onSearch: onSearch!,
              )
            : null,
      );
    });
  }

  @override
  void onPageHidden() {}

  List<Widget> get actions => [];

  Widget? get floatingActionButton => null;

  Widget? get leading => null;

  Function(String)? get onSearch => null;

  Function(List<String>)? get onKeywordsUpdate => null;
}

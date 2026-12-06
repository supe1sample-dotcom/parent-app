import 'package:flutter/widgets.dart';
import '../features/home/controllers/parent_app_controller.dart';

/// Provides [ParentAppController] across the entire widget tree without external boilerplate.
class AppScope extends InheritedNotifier<ParentAppController> {
  const AppScope({
    super.key,
    required ParentAppController controller,
    required super.child,
  }) : super(notifier: controller);

  static ParentAppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found above in the widget tree.');
    return scope!.notifier!;
  }

  static ParentAppController read(BuildContext context) {
    final element =
        context.getElementForInheritedWidgetOfExactType<AppScope>();
    final widget = element?.widget as AppScope?;
    assert(widget != null, 'No AppScope found above in the widget tree.');
    return widget!.notifier!;
  }
}

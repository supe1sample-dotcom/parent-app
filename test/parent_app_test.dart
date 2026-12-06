import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_bus_parent_app/app/app.dart';
import 'package:school_bus_parent_app/features/home/controllers/parent_app_controller.dart';

void main() {
  testWidgets('Home displays all three children without pickup location',
      (tester) async {
    final controller = ParentAppController();
    await tester.pumpWidget(SafeRideParentApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Rahul Sharma'), findsOneWidget);
    expect(find.text('Ananya Sharma'), findsOneWidget);
    expect(find.text('Kabir Sharma'), findsOneWidget);

    expect(find.text('Pickup'), findsWidgets);
    expect(find.text('Drop'), findsOneWidget);
    expect(find.text('Stop: City Garden'), findsNothing);
  });

  testWidgets(
      'Bus details shows conductor, driver/conductor call buttons, and isolates stop updates',
      (tester) async {
    final controller = ParentAppController();
    await tester.pumpWidget(SafeRideParentApp(controller: controller));
    await tester.pumpAndSettle();

    // Open Rahul's Bus Details
    await tester.tap(find.text('Rahul Sharma'));
    await tester.pumpAndSettle();

    expect(find.text('Demo Tracking'), findsOneWidget);
    expect(find.text('Pickup Trip'), findsNothing);
    expect(find.text('Rajesh Verma'), findsOneWidget);
    expect(find.text('Suresh Kumar'), findsOneWidget);
    expect(find.bySemanticsLabel('Call Driver Rajesh Verma'), findsOneWidget);
    expect(
        find.bySemanticsLabel('Call Conductor Suresh Kumar'), findsOneWidget);
    expect(find.text('Selected Stop: City Garden'), findsOneWidget);

    // Open Stop Selection
    await tester.tap(find.text('Selected Stop: City Garden'));
    await tester.pumpAndSettle();

    // Save button starts disabled until a stop is chosen
    final saveFinder = find.widgetWithText(ElevatedButton, 'Save Stop');
    expect(tester.widget<ElevatedButton>(saveFinder).onPressed, isNull);

    // Pick Main Market
    await tester.tap(find.text('Main Market').last);
    await tester.pumpAndSettle();

    expect(tester.widget<ElevatedButton>(saveFinder).onPressed, isNotNull);
    await tester.tap(saveFinder);
    await tester.pumpAndSettle();

    // Rahul's stop updated, Ananya's and Kabir's remain unchanged
    expect(find.text('Selected Stop: Main Market'), findsOneWidget);
    expect(controller.childById('child_rahul')?.selectedStopId,
        'stop_main_market');
    expect(controller.childById('child_ananya')?.selectedStopId,
        'stop_central_park');
    expect(controller.childById('child_kabir')?.selectedStopId,
        'stop_green_avenue');
  });

  testWidgets(
      'Attendance shows month selector, full month logs, omits Trip column, and shows Picked/Dropped icons with times below',
      (tester) async {
    final controller = ParentAppController();
    await tester.pumpWidget(SafeRideParentApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();

    expect(find.text('Attendance History'), findsOneWidget);
    expect(find.text('April 2026'), findsOneWidget);
    expect(find.text('Trip'), findsNothing);
    expect(find.text('Picked'), findsWidgets);
    expect(find.text('Dropped'), findsWidgets);
    expect(find.text('06:45 AM'), findsOneWidget);
    expect(find.text('30 Apr'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Select attendance month'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('March 2026').last);
    await tester.pumpAndSettle();

    expect(controller.attendanceSelectedMonthKey, '2026-03');
    expect(find.text('31 Mar'), findsOneWidget);
  });

  testWidgets(
      'Settings supports Dark Mode toggle and opens Notification Settings via Notifications tab',
      (tester) async {
    final controller = ParentAppController();
    await tester.pumpWidget(SafeRideParentApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Edit'), findsNothing);
    expect(find.text('Manage Children'), findsNothing);
    expect(find.text('Dark Mode'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);

    // Toggle Dark Mode ON
    await tester.tap(find.text('Dark Mode'));
    await tester.pumpAndSettle();
    expect(controller.isDarkMode, isTrue);

    // Open Notifications tab -> Notification Settings screen appears
    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Notification Settings'), findsOneWidget);
    expect(find.text('20 min'), findsOneWidget);
    expect(find.text('30 min'), findsOneWidget);

    await tester.tap(find.text('20 min'));
    await tester.pumpAndSettle();
    expect(controller.preferencesForChild('child_rahul').nearStopMinutes, 20);
  });

  testWidgets('Renders cleanly on small 320x568 Android screen without overflow',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = ParentAppController();
    await tester.pumpWidget(SafeRideParentApp(controller: controller));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}

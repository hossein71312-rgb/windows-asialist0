// Stub for builds without notifications (Windows / lite).
// NotifyPage lives in v16.dart; only the functions/state it needs are here.

dynamic notifyOn = false;

Future<void> notifyInit() async {}

Future<void> notifyRefresh() async {}

dynamic notifyAllow([dynamic a, dynamic b]) => Future<bool>.value(false);

Future<void> notifyTest() async {}

import 'package:shared/shared.dart';

class FirebaseErrorLogger extends TalkerObserver {
  void _sendErrorToCrashlytics(
    dynamic error,
    StackTrace? stackTrace,
    dynamic reason,
  ) {
    FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace ?? StackTrace.current,
      reason: reason,
    );
  }

  @override
  void onError(TalkerError err) {
    _sendErrorToCrashlytics(err, err.stackTrace, err.message);
  }

  @override
  void onException(err) {
    _sendErrorToCrashlytics(err, err.stackTrace, err.message);
  }
}

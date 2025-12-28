import 'package:logger_service/src/firebase_error_logger.dart';
import 'package:shared/shared.dart';

@LazySingleton()
class LoggerService {
  static Talker? _talker;

  void _init() {
    if (_talker != null) return; // Hanya bisa diinisialisasi sekali
    _talker = Talker(
      logger: TalkerLogger(
        settings: TalkerLoggerSettings(
          level: kDebugMode ? LogLevel.verbose : LogLevel.warning,
        ),
      ),
      observer: FirebaseErrorLogger(),
    );
  }

  Talker get instance {
    if (_talker == null) {
      _init();
    }
    return _talker!;
  }

  TalkerBlocObserver getBlocObserver({TalkerBlocLoggerSettings? settings}) {
    if (_talker == null) {
      _init();
    }
    return TalkerBlocObserver(
      talker: _talker!,
      settings: settings ?? const TalkerBlocLoggerSettings(),
    );
  }

  TalkerDioLogger getDioLogger({TalkerDioLoggerSettings? settings}) {
    if (_talker == null) {
      _init();
    }
    return TalkerDioLogger(
      talker: _talker!,
      settings: settings ?? const TalkerDioLoggerSettings(),
    );
  }
}

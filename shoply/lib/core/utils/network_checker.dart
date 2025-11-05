

import 'package:data_connection_checker_nulls/data_connection_checker_nulls.dart';

class NetworkChecker {
  static Future<bool> get hasConnection async => await DataConnectionChecker().hasConnection;
}

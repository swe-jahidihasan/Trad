import 'package:trade_app/core/routes/route_path.dart';


// route base path add extension
extension RoutebasePathExt on String {
  String get addBasePath {
    return RoutePath.basePath + this;
  }
}

//api base path add extension
// extension ApiBasePathExt on String {
//   String get addBaseUrl {
//
//   }
// }
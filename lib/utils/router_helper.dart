import 'package:services_app/utils/resources.dart';

class RouterHelper {
  pushReplacement(BuildContext context, Widget newPage) {
    return Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => newPage,
        ));
  }

  push(BuildContext context, Widget newPage) {
    return Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => newPage,
        ));
  }

  pop(BuildContext context) {
    return Navigator.pop(context);
  }

  getRouteBuilder(BuildContext context, Widget newPage) {
    return MaterialPageRoute(builder: (context) => newPage);
  }
}

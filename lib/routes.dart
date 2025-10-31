import 'package:get/get.dart';
import 'presentation/pages/home_page.dart';


class Routes {
static const home = '/';


static final pages = [
GetPage(name: home, page: () => const HomePage()),
];
}
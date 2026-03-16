import 'package:get/get.dart';

import 'app_routes.dart';
import '../presentation/views/feed/home_feed_screen.dart';
import '../presentation/controllers/feed_controller.dart';
import '../presentation/controllers/story_controller.dart';

/// Maps every [AppRoutes] constant to its corresponding view and binding.
class AppPages {
  AppPages._();

  static const String initial = AppRoutes.home;

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeFeedScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FeedController());
        Get.lazyPut(() => StoryController());
      }),
      transition: Transition.fadeIn,
    ),
  ];
}

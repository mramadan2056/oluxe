import 'package:get/get.dart';

import '../networking/network_handler.dart';

class BaseRepository {
  Map<String, dynamic> body = {};

  final NetworkHandler networkHandler = Get.find();
}

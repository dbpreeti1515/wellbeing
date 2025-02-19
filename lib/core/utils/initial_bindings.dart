import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/data sources/local/storage_utility.dart';
import '../network/network_manager.dart';
import 'pref_utils.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies()async {
    Get.put(PrefUtils());
    Get.put(NetworkManager());
   await GetStorage.init();
    await AppLocalStorage.init("myAppStorage");



  }
}

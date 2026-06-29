// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// class ShareController extends GetxController {
//
//   RxString sharedFilePath = "".obs;
//
//   void setSharedFile(String path){
//     sharedFilePath.value = path;
//   }
//
//   void clear(){
//     sharedFilePath.value = "";
//   }
//
// }

import 'package:get/get.dart';

class ShareController extends GetxController {

  RxList<String> sharedFilePaths = <String>[].obs;

  void setSharedFiles(List<String> paths) {
    sharedFilePaths.assignAll(paths);
  }

  void clear() {
    sharedFilePaths.clear();
  }
}
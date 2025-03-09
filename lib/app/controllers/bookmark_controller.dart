import 'package:get/get.dart';
import 'package:raynaa_app/app/providers/bookmark_provider.dart';

class BookmarkController extends GetxController {
  var selectedItemId = -1.obs;
  RxBool onLoadingToggleBookmark = false.obs;
  Future<void> toggleBookmark(int itemId) async {
    BookmarkProvider()
        .ToggleBookmark(
      itemId: itemId,
      onLoading: () => onLoadingToggleBookmark(true),
      onFinal: () => onLoadingToggleBookmark(false),
    )
        .then((value) {
      if (value) {
        print('bookmark toggled Successfully');
      }
    });
  }
}

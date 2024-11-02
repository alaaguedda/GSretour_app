import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/user_model.dart'; // Update the path according to your project structure
import 'package:raynaa_app/app/providers/user_provider.dart';


class UserController extends GetxController {
  RxBool isLoadingUser = false.obs;
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchUser(); // Automatically fetch user data when the controller is initialized
  }

  void fetchUser() async {
    isLoadingUser(true);
    String token = await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken,
        type: DataTypes.string); // Load token from local storage

    try {
      UserModel? fetchedUser = await UserProvider().fetchUser(token);
      if (fetchedUser != null) {
        currentUser.value = fetchedUser; // Update the current user
      } else {
        print('No user fetched');
      }
    } catch (error) {
      print('Error fetching user: $error');
    } finally {
      isLoadingUser(false);
    }
  }
}


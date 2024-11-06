import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';


class PercentageRateController extends GetxController {

  // Observable for the maximum star rating from the company details
  RxInt maxRating = 0.obs;

  // Observables for star booleans
  var isFiveMax = false.obs;
  var isFourMax = false.obs;
  var isThreeMax = false.obs;
  var isTwoMax = false.obs;
  var isOneMax = false.obs;

  // Track whether the max has been initialized
  var isInitialized = false.obs;

  @override
  void onInit() {
    super.onInit();

    }
    void resetMaxFlags() {
  isFiveMax.value = false;
  isFourMax.value = false;
  isThreeMax.value = false;
  isTwoMax.value = false;
  isOneMax.value = false;
}


  void updateMaxRating(int maxStarRating) {
    print('Updating max rating to: $maxStarRating');
    maxRating.value = maxStarRating;
    
    
    isFiveMax.value = maxStarRating == 5;
    isFourMax.value = maxStarRating == 4;
    isThreeMax.value = maxStarRating == 3;
    isTwoMax.value = maxStarRating == 2;
    isOneMax.value = maxStarRating == 1;
  }

  
  
}


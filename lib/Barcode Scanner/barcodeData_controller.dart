import 'package:get/get.dart';
import '../Services/httpServices.dart';
import 'barcodeData_model.dart';

class BarcodedataController extends GetxController {
  bool isLoading = false;
  bool hasSearched = false;
  List<Asset> assetList = [];
  String errorMessage = "";

  Future<void> postGetAssetDetails(String barcode) async {
    hasSearched = true; // ✅ button press hua
    assetList = [];
    isLoading = true;
    errorMessage = "";
    update();

    try {
      final response = await httpServices.getAssetDetails(barcode);

      if (response.dataList.isNotEmpty) {
        assetList = response.dataList;
      } else {
        assetList.clear();
        errorMessage = response.message;
      }
    } catch (e) {
      errorMessage = "Something went wrong";
    } finally {
      isLoading = false;
      update();
    }
  }
}

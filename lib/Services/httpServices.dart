import 'dart:convert';
import 'package:barcode_scanner/Barcode%20Scanner/barcodeData_model.dart';
import 'package:http/http.dart' as http;
import '../Services/globalVariables.dart';

HttpServices httpServices = HttpServices();

class HttpServices {
  Future<AssetResponseModel> getAssetDetails(String barcode) async {
    try {
      const url = "${baseURL}GetAssetDetails";

      final response = await http.post(
        Uri.parse(url),
        body: {'strQuery': barcode},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        if (jsonData.isEmpty) {
          throw Exception('Empty response from API');
        }
        final AssetResponseModel assetResponseModel =
            AssetResponseModel.fromJson(jsonData);

        return assetResponseModel;
      } else {
        throw Exception(
          'Failed to fetch Asset Details with status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Failed to fetch Asset Details with error: $e');
    }
  }
}

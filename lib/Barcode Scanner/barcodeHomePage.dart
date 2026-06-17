// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'barcodeData_controller.dart';
// import 'barcodeScanScreen.dart';

// class BarcodeHome extends StatefulWidget {
//   const BarcodeHome({super.key});

//   @override
//   State<BarcodeHome> createState() => _BarcodeHomeState();
// }

// class _BarcodeHomeState extends State<BarcodeHome> {
//   BarcodedataController barcodedataController = Get.put(
//     BarcodedataController(),
//   );
//   String? scannedCode;

//   Future<void> _openScanner() async {
//     final result = await Navigator.push<String?>(
//       context,
//       MaterialPageRoute(builder: (_) => const BarcodeScanScreen()),
//     );
//     barcodedataController.hasSearched = false;
//     if (result != null && result.trim().isNotEmpty) {
//       setState(() => scannedCode = result);
//     }
//     barcodedataController.postGetAssetDetails(scannedCode!);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final w = MediaQuery.of(context).size.width;

//     Widget assetRow(String title, String value, double w) {
//       return Padding(
//         padding: const EdgeInsets.only(bottom: 6),
//         child: RichText(
//           text: TextSpan(
//             style: TextStyle(fontSize: w * 0.035, color: Colors.black),
//             children: [
//               TextSpan(
//                 text: title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black54,
//                 ),
//               ),
//               TextSpan(text: value),
//             ],
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text("Barcode Scanner", style: TextStyle(color: Colors.white)),
//         backgroundColor: const Color(0xFF1A87DE),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             SizedBox(height: MediaQuery.of(context).size.height * 0.03),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _openScanner,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF1A87DE),
//                 ),
//                 child: Text(
//                   "Scan Barcode",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: w * 0.045,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),

//             SizedBox(height: MediaQuery.of(context).size.height * 0.03),

//             // Show scanned code (only after scan)
//             if (scannedCode != null) ...[
//               Text(
//                 "Scanned Code:",
//                 style: TextStyle(
//                   color: Color(0xFF1A87DE),
//                   fontSize: w * 0.05,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SelectableText(
//                 scannedCode!,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: w * 0.05,
//                   color: Colors.black54,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),

//               SizedBox(height: MediaQuery.of(context).size.height * 0.03),

//               GetBuilder<BarcodedataController>(
//                 builder: (controller) {
//                   if (!controller.hasSearched) {
//                     return const SizedBox();
//                   }

//                   /// Loader
//                   if (controller.isLoading) {
//                     return const Padding(
//                       padding: EdgeInsets.only(top: 20),
//                       child: CircularProgressIndicator(),
//                     );
//                   }

//                   /// Error / No Data
//                   if (controller.assetList.isEmpty) {
//                     return Padding(
//                       padding: const EdgeInsets.only(top: 20),
//                       child: Text(
//                         "No Record Found!",
//                         style: const TextStyle(color: Colors.red),
//                       ),
//                     );
//                   }

//                   /// DATA
//                   final asset = controller.assetList.first;

//                   return Container(
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(10),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.3),
//                           spreadRadius: 2,
//                           blurRadius: 5,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: Color(0xFF1A87DE),
//                             borderRadius: const BorderRadius.only(
//                               topLeft: Radius.circular(10),
//                               topRight: Radius.circular(10),
//                             ),
//                           ),
//                           child: Text(
//                             "Asset Details",
//                             style: TextStyle(
//                               fontSize:
//                                   MediaQuery.of(context).size.width * 0.045,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                         ),
//                         SizedBox(
//                           height: MediaQuery.of(context).size.height * 0.01,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(5.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               assetRow("Asset Name: ", asset.altname, w),
//                               assetRow("Asset Code:  ", asset.assetname, w),
//                               assetRow("Campus:        ", asset.campus, w),
//                               assetRow("Asset Type:   ", asset.assetType, w),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'barcodeData_controller.dart';
import 'barcodeScanScreen.dart';

class BarcodeHome extends StatefulWidget {
  const BarcodeHome({super.key});

  @override
  State<BarcodeHome> createState() => _BarcodeHomeState();
}

class _BarcodeHomeState extends State<BarcodeHome> {
  final BarcodedataController barcodedataController = Get.put(
    BarcodedataController(),
  );

  String? scannedCode;

  Future<void> _openScanner() async {
    final result = await Navigator.push<String?>(
      context,
      MaterialPageRoute(builder: (_) => const BarcodeScanScreen()),
    );

    if (result == null || result.trim().isEmpty) return;

    setState(() => scannedCode = result.trim());

    // ✅ reset previous search state + data
    // barcodedataController.resetSearch();

    // ✅ fetch details for this barcode
    barcodedataController.postGetAssetDetails(scannedCode!);
  }

  Widget _infoRow(String title, String value, double w) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.black,
                fontSize: w * 0.035,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(color: Colors.black87, fontSize: w * 0.035),
            ),
          ],
        ),
        softWrap: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A87DE),
        centerTitle: true,
        title: const Text(
          "Barcode Scanner",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.width * 0.12,
                            width: MediaQuery.of(context).size.width * 0.12,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A87DE).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.qr_code_scanner,
                              color: Color(0xFF1A87DE),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Scan an Asset Barcode",
                                  style: TextStyle(
                                    fontSize: w * 0.045,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Tap the button below to open camera and scan.",
                                  style: TextStyle(
                                    fontSize: w * 0.035,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: h * 0.02),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,

                        child: ElevatedButton(
                          onPressed: _openScanner,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1A87DE),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Scan Barcode",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: w * 0.040,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: h * 0.02),

              if (scannedCode != null) ...[
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Scanned Code:",
                          style: TextStyle(
                            color: const Color(0xFF1A87DE),
                            fontSize: w * 0.042,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SelectableText(
                          scannedCode!,
                          style: TextStyle(
                            fontSize: w * 0.042,
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
              ],

              GetBuilder<BarcodedataController>(
                builder: (controller) {
                  if (!controller.hasSearched) return const SizedBox();

                  if (controller.isLoading) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.assetList.isEmpty) {
                    return Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: Colors.red),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "No Record Found!",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: w * 0.038,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 14,
                          ),
                          decoration: const BoxDecoration(
                            color: Color(0xFF1A87DE),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            ),
                          ),
                          child: Text(
                            "Asset Details",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: w * 0.045,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight:
                                MediaQuery.of(context).size.height * 0.45,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: ListView.builder(
                              itemCount: controller.assetList.length,
                              shrinkWrap: true,
                              physics: AlwaysScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final asset = controller.assetList[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _infoRow("Asset Name", asset.altname, w),
                                      _infoRow(
                                        "Asset Code",
                                        asset.assetname,
                                        w,
                                      ),
                                      _infoRow("Campus", asset.campus, w),
                                      _infoRow(
                                        "Purchase Date",
                                        asset.purchasedate.toString() ==
                                                "01.01.1900"
                                            ? "N/A"
                                            : asset.purchasedate.toString(),
                                        w,
                                      ),
                                      _infoRow(
                                        "Asset Type",
                                        asset.assetType,
                                        w,
                                      ),
                                      if (index !=
                                          controller.assetList.length - 1)
                                        const Divider(),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

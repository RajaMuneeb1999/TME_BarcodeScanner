class AssetResponseModel {
  final List<Asset> dataList;
  final String message;
  final bool hasError;

  AssetResponseModel({
    required this.dataList,
    required this.message,
    required this.hasError,
  });

  factory AssetResponseModel.fromJson(Map<String, dynamic> json) {
    /// ✅ CASE 1 — Data exists
    if (json['DataList'] != null && json['DataList'] is List) {
      List<Asset> assets = (json['DataList'] as List)
          .map((e) => Asset.fromJson(e))
          .toList();

      return AssetResponseModel(dataList: assets, message: "", hasError: false);
    }

    /// ✅ CASE 2 — Error / No Data
    return AssetResponseModel(
      dataList: [],
      message: json['Message'] ?? "No Record Found",
      hasError: true,
    );
  }
}

class Asset {
  final String links;
  final String altname;
  final String assetType;
  final String assetname;
  final String campus;
  final String purchasedate;
  final String subsidiary;

  Asset({
    required this.links,
    required this.altname,
    required this.assetType,
    required this.assetname,
    required this.campus,
    required this.purchasedate,
    required this.subsidiary,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      links: json['links']?.toString() ?? "",
      altname: json['altname']?.toString() ?? "",

      // ✅ SAFE (handles backend change)
      assetType:
          json['asset type']?.toString() ?? json['assetType']?.toString() ?? "",

      assetname: json['assetname']?.toString() ?? "",
      campus: json['campus']?.toString() ?? "",
      purchasedate: json['purchasedate']?.toString() ?? "",
      subsidiary: json['subsidiary']?.toString() ?? "",
    );
  }
}

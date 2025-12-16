class Farmer {
  final String name;
  final String mobile;
  final String pincode;
  final String state;
  final String district;
  final String taluka;
  final String village;
  final String crop;
  final double acreage;
  final String harvestDate;
  final double distanceKm;

  Farmer({
    required this.name,
    required this.mobile,
    required this.pincode,
    required this.state,
    required this.district,
    required this.taluka,
    required this.village,
    required this.crop,
    required this.acreage,
    required this.harvestDate,
    required this.distanceKm,
  });

  factory Farmer.fromJson(Map<String, dynamic> json) {
    return Farmer(
      name: json["name"]?.toString() ?? "",
      mobile: json["mobile"]?.toString() ?? "",
      pincode: json["pincode"]?.toString() ?? "",
      state: json["state"]?.toString() ?? "",
      district: json["district"]?.toString() ?? "",
      taluka: json["taluka"]?.toString() ?? "",
      village: json["village"]?.toString() ?? "",
      crop: json["crop"]?.toString() ?? "",
      acreage: (json["acreage"] as num?)?.toDouble() ?? 0.0,
      harvestDate: json["harvestDate"]?.toString() ?? "",
      distanceKm: (json["distanceKm"] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "mobile": mobile,
        "pincode": pincode,
        "state": state,
        "district": district,
        "taluka": taluka,
        "village": village,
        "crop": crop,
        "acreage": acreage,
        "harvestDate": harvestDate,
        "distanceKm": distanceKm,
      };
}

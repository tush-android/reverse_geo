/*class Apiresponse {
  List<Geo>? Data;
  Apiresponse({this.Data});
}*/

class ApiResponse {
  final List<Geo> data;
  ApiResponse({required this.data});
  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List ?? []);
    List<Geo> geoList = list.map((e) => Geo.fromJson(e)).toList();
    return ApiResponse(data: geoList);
    //return ApiResponse(data: list.map((e) => Geo.fromJson(e)).toList());
  }
}

class Geo {
  double? lat;
  double? lng;
  String? county; //city name
  String? postal_code;
  String? region;
  String? address_name;
  String? region_code;
  String? Country;
  String? countryCode;
  String? continent;

  //constructer
  Geo({
    required this.lat,
    required this.lng,
    required this.county,
    required this.postal_code,
    required this.region,
    required this.address_name,
    required this.region_code,
    required this.Country,
    required this.countryCode,
    required this.continent,
  });

  factory Geo.fromJson(Map<String, dynamic> json) {
    double? parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return Geo(
      lat: parseDouble(json['lat']),
      lng: parseDouble(json['lng']),
      county: json['county'] ?? '',
      postal_code: json['postal_code']?.toString() ?? '',
      region: json['region'] ?? '',
      address_name: json['name'] ?? '',
      region_code: json['region_code'] ?? '',
      Country: json['country'] ?? '',
      countryCode: json['country_code'] ?? '',
      continent: json['continent'] ?? '',
    );
  }
}

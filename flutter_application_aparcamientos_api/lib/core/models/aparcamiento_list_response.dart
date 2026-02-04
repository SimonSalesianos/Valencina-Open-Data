class AparcamientoListResponse {
  final int totalCount;
  final List<Aparcamiento> results;

  AparcamientoListResponse({
    required this.totalCount,
    required this.results,
  });

  factory AparcamientoListResponse.fromJson(Map<String, dynamic> json) {
    final total = (json['total_count'] as num?)?.toInt() ?? 0;
    final raw = (json['results'] as List?) ?? const [];

    final items = raw
        .whereType<Map>()
        .map((e) => Aparcamiento.fromJson(e.cast<String, dynamic>()))
        .toList();

    return AparcamientoListResponse(totalCount: total, results: items);
  }
}

class Aparcamiento {
  final int objectId;
  final String tipo;
  final int plazas;
  final double? lat;
  final double? lon;

  Aparcamiento({
    required this.objectId,
    required this.tipo,
    required this.plazas,
    required this.lat,
    required this.lon,
  });

  factory Aparcamiento.fromJson(Map<String, dynamic> json) {
    final geo = (json['geo_point_2d'] as Map?)?.cast<String, dynamic>();

    return Aparcamiento(
      objectId: (json['objectid'] as num?)?.toInt() ?? -1,
      tipo: (json['tipo'] ?? '-').toString(),
      plazas: (json['plazas'] as num?)?.toInt() ?? 0,
      lon: (geo?['lon'] as num?)?.toDouble(),
      lat: (geo?['lat'] as num?)?.toDouble(),
    );
  }
}

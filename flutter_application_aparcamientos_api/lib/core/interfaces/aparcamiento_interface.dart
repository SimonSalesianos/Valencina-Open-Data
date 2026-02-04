import '../models/aparcamiento_list_response.dart';

abstract class AparcamientoRepository {
  Future<AparcamientoListResponse> getAparcamientos({
    int limit,
    int offset,
  });
}

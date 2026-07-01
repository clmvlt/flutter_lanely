import 'package:lanely/core/network/api_client.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/network/query_params.dart';
import 'package:lanely/core/utils/json.dart';
import 'package:lanely/features/tours/domain/tour.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';

class ToursApi {
  ToursApi(this._client);

  final ApiClient _client;

  Future<PageResponse<TourSummary>> getTours({
    TourStatus? status,
    int page = 0,
    int size = 20,
    List<String>? sort,
  }) async {
    final response = await _client.get(
      '/profile/tours',
      query: buildPageQuery(
        page: page,
        size: size,
        sort: sort,
        extra: status != null ? {'status': status.wire} : null,
      ),
    );
    return PageResponse.fromJson(requireMap(response.data), TourSummary.fromJson);
  }

  Future<Tour> getTour(String tourId) async {
    final response = await _client.get('/profile/tours/$tourId');
    return Tour.fromJson(requireMap(response.data));
  }

  Future<Tour> changeStatus(
    String tourId, {
    required TourStatus status,
    String? note,
    double? latitude,
    double? longitude,
  }) async {
    final response = await _client.post(
      '/profile/tours/$tourId/status',
      data: {
        'status': status.wire,
        if (note != null) 'note': note,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
      },
    );
    return Tour.fromJson(requireMap(response.data));
  }

  Future<PageResponse<StatusHistoryEntry>> getStatusHistory(
    String tourId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _client.get(
      '/profile/tours/$tourId/status-history',
      query: buildPageQuery(page: page, size: size),
    );
    return PageResponse.fromJson(
      requireMap(response.data),
      StatusHistoryEntry.fromJson,
    );
  }
}

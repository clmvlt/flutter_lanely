import 'package:dio/dio.dart';
import 'package:lanely/core/network/api_client.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/network/query_params.dart';
import 'package:lanely/core/utils/json.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';

class WaybillsApi {
  WaybillsApi(this._client);

  final ApiClient _client;

  Future<PageResponse<WaybillSummary>> getWaybills({
    WaybillStatus? status,
    WaybillDateField? dateField,
    DateTime? dateFrom,
    DateTime? dateTo,
    int page = 0,
    int size = 20,
    List<String>? sort,
  }) async {
    final response = await _client.get(
      '/profile/waybills',
      query: buildPageQuery(
        page: page,
        size: size,
        sort: sort,
        extra: {
          if (status != null) 'status': status.wire,
          if (dateField != null) 'dateField': dateField.wire,
          if (dateFrom != null) 'dateFrom': dateFrom.toUtc().toIso8601String(),
          if (dateTo != null) 'dateTo': dateTo.toUtc().toIso8601String(),
        },
      ),
    );
    return PageResponse.fromJson(
      requireMap(response.data),
      WaybillSummary.fromJson,
    );
  }

  Future<Waybill> getWaybill(String waybillId) async {
    final response = await _client.get('/profile/waybills/$waybillId');
    return Waybill.fromJson(requireMap(response.data));
  }

  Future<Waybill> changeStatus(
    String waybillId, {
    required WaybillStatus status,
    String? failureReason,
    String? note,
    double? latitude,
    double? longitude,
  }) async {
    final response = await _client.post(
      '/profile/waybills/$waybillId/status',
      data: {
        'status': status.wire,
        if (failureReason != null) 'failureReason': failureReason,
        if (note != null) 'note': note,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
      },
    );
    return Waybill.fromJson(requireMap(response.data));
  }

  Future<Waybill> changeParcelStatus(
    String waybillId,
    String parcelId, {
    required ParcelStatus status,
    String? note,
    double? latitude,
    double? longitude,
  }) async {
    final response = await _client.post(
      '/profile/waybills/$waybillId/parcels/$parcelId/status',
      data: {
        'status': status.wire,
        if (note != null) 'note': note,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
      },
    );
    return Waybill.fromJson(requireMap(response.data));
  }

  Future<PageResponse<StatusHistoryEntry>> getStatusHistory(
    String waybillId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _client.get(
      '/profile/waybills/$waybillId/status-history',
      query: buildPageQuery(page: page, size: size),
    );
    return PageResponse.fromJson(
      requireMap(response.data),
      StatusHistoryEntry.fromJson,
    );
  }

  Future<PageResponse<StatusHistoryEntry>> getParcelStatusHistory(
    String waybillId,
    String parcelId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _client.get(
      '/profile/waybills/$waybillId/parcels/$parcelId/status-history',
      query: buildPageQuery(page: page, size: size),
    );
    return PageResponse.fromJson(
      requireMap(response.data),
      StatusHistoryEntry.fromJson,
    );
  }

  Future<Waybill> addSignature(
    String waybillId, {
    required WaybillPartyRole role,
    required String signerName,
    String? place,
    SignatureMethod? method,
  }) async {
    final response = await _client.post(
      '/profile/waybills/$waybillId/signatures',
      data: {
        'role': role.wire,
        'signerName': signerName,
        if (place != null) 'place': place,
        if (method != null) 'method': method.wire,
      },
    );
    return Waybill.fromJson(requireMap(response.data));
  }

  Future<Waybill> uploadProof(
    String waybillId, {
    required String filePath,
    String? filename,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(filePath, filename: filename),
    });
    final response = await _client.postMultipart(
      '/profile/waybills/$waybillId/proof',
      formData,
    );
    return Waybill.fromJson(requireMap(response.data));
  }
}

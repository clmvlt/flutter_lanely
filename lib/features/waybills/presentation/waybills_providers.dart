import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/waybills/data/waybills_api.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';

final waybillsApiProvider = Provider<WaybillsApi>(
  (ref) => WaybillsApi(ref.watch(apiClientProvider)),
);

final dayOrdersProvider = FutureProvider.autoDispose
    .family<List<WaybillSummary>, DateTime>((ref, day) async {
      final api = ref.watch(waybillsApiProvider);
      final from = DateTime(day.year, day.month, day.day);
      final to = DateTime(day.year, day.month, day.day + 1);

      final pages = await Future.wait([
        api.getWaybills(
          dateField: WaybillDateField.pickup,
          dateFrom: from,
          dateTo: to,
          size: 100,
        ),
        api.getWaybills(
          dateField: WaybillDateField.delivery,
          dateFrom: from,
          dateTo: to,
          size: 100,
        ),
      ]);

      final byId = <String, WaybillSummary>{};
      for (final page in pages) {
        for (final order in page.content) {
          byId[order.id] = order;
        }
      }
      return byId.values.toList();
    });

final waybillDetailProvider = FutureProvider.autoDispose
    .family<Waybill, String>(
      (ref, waybillId) => ref.watch(waybillsApiProvider).getWaybill(waybillId),
    );

final waybillHistoryProvider = FutureProvider.autoDispose
    .family<PageResponse<StatusHistoryEntry>, String>(
      (ref, waybillId) =>
          ref.watch(waybillsApiProvider).getStatusHistory(waybillId, size: 50),
    );

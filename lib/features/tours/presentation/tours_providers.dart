import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/features/tours/data/tours_api.dart';
import 'package:lanely/features/tours/domain/tour.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';

final toursApiProvider = Provider<ToursApi>(
  (ref) => ToursApi(ref.watch(apiClientProvider)),
);

final toursProvider = FutureProvider.autoDispose
    .family<PageResponse<TourSummary>, TourStatus?>(
  (ref, status) => ref.watch(toursApiProvider).getTours(status: status),
);

final tourDetailProvider = FutureProvider.autoDispose.family<Tour, String>(
  (ref, tourId) => ref.watch(toursApiProvider).getTour(tourId),
);

final tourHistoryProvider = FutureProvider.autoDispose
    .family<PageResponse<StatusHistoryEntry>, String>(
  (ref, tourId) =>
      ref.watch(toursApiProvider).getStatusHistory(tourId, size: 50),
);

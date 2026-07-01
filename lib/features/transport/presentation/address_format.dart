import 'package:lanely/features/transport/domain/value_objects.dart';

String formatAddress(Address? address) {
  if (address == null) return '-';
  final cityLine = [address.postalCode, address.city]
      .where((e) => e != null && e.isNotEmpty)
      .join(' ')
      .trim();
  final parts = [
    address.line1,
    address.line2,
    cityLine.isEmpty ? null : cityLine,
    address.country,
  ].where((e) => e != null && e.isNotEmpty).toList();
  return parts.isEmpty ? '-' : parts.join(', ');
}

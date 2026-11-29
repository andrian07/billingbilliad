class ReceiptPeriod {
  final String label;
  final Duration duration;
  final int cost;

  const ReceiptPeriod({
    required this.label,
    required this.duration,
    required this.cost,
  });
}

class Receipt {
  final String businessName;
  final String businessAddress;
  final String invoiceNumber;
  final String tableLabel;
  final List<ReceiptPeriod> periods;
  final DateTime date;
  final DateTime startAt;
  final DateTime endAt;
  final Duration totalDuration;
  final int subtotal;
  final int discountAmount;
  final String? promoName;
  final int grandTotal;
  final String paymentMethod;
  final String cashierName;
  final bool isReprint;

  const Receipt({
    required this.businessName,
    required this.businessAddress,
    required this.invoiceNumber,
    required this.tableLabel,
    required this.periods,
    required this.date,
    required this.startAt,
    required this.endAt,
    required this.totalDuration,
    required this.subtotal,
    required this.discountAmount,
    this.promoName,
    required this.grandTotal,
    required this.paymentMethod,
    required this.cashierName,
    this.isReprint = false,
  });

  /// Billing totals are rounded up to the next Rp1.000 by the backend; the
  /// difference isn't stored separately, so it's derived here for the
  /// "Pembulatan" line on the printed receipt (0 when nothing was rounded).
  /// Rounding up to the next thousand is always 1..999, so anything outside
  /// that range comes from how the discount was stored (e.g. fixed-price
  /// promos on reprints), not from rounding, and isn't shown.
  int get rounding {
    final diff = grandTotal - (subtotal - discountAmount);
    return diff > 0 && diff < 1000 ? diff : 0;
  }
}

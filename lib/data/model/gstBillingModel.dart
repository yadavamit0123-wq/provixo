/// GST breakup returned by cart / custom-job / booking APIs.
/// Amounts are display-only; the app never computes GST locally.
class GstBilling {
  GstBilling({
    this.enabled,
    this.baseFinalTotal,
    this.platformFee,
    this.platformFeeGst,
    this.platformFeeCgst,
    this.platformFeeSgst,
    this.platformFeeIgst,
    this.section95Applied,
    this.section95Gst,
    this.section95Cgst,
    this.section95Sgst,
    this.section95Igst,
    this.customerState,
    this.supplyType,
    this.customerPayable,
    this.customerInvoiceNo,
    this.finalTotal,
  });

  factory GstBilling.fromJson(final Map<String, dynamic> json) => GstBilling(
    enabled: json['enabled']?.toString(),
    baseFinalTotal: json['base_final_total']?.toString(),
    platformFee: json['platform_fee']?.toString(),
    platformFeeGst: json['platform_fee_gst']?.toString(),
    platformFeeCgst: json['platform_fee_cgst']?.toString(),
    platformFeeSgst: json['platform_fee_sgst']?.toString(),
    platformFeeIgst: json['platform_fee_igst']?.toString(),
    section95Applied: json['section_9_5_applied']?.toString(),
    section95Gst: json['section_9_5_gst']?.toString(),
    section95Cgst: json['section_9_5_cgst']?.toString(),
    section95Sgst: json['section_9_5_sgst']?.toString(),
    section95Igst: json['section_9_5_igst']?.toString(),
    customerState: json['customer_state']?.toString(),
    supplyType: json['supply_type']?.toString(),
    customerPayable: json['customer_payable']?.toString(),
    customerInvoiceNo: json['customer_invoice_no']?.toString(),
    finalTotal: json['final_total']?.toString(),
  );

  /// Returns null when `gst_billing` is missing, null, empty, or disabled.
  static GstBilling? tryParse(final dynamic raw) {
    if (raw is! Map || raw.isEmpty) return null;
    final billing = GstBilling.fromJson(Map<String, dynamic>.from(raw));
    if (billing.enabled == '0') return null;
    return billing;
  }

  final String? enabled;
  final String? baseFinalTotal;
  final String? platformFee;
  final String? platformFeeGst;
  final String? platformFeeCgst;
  final String? platformFeeSgst;
  final String? platformFeeIgst;
  final String? section95Applied;
  final String? section95Gst;
  final String? section95Cgst;
  final String? section95Sgst;
  final String? section95Igst;
  final String? customerState;
  final String? supplyType;
  final String? customerPayable;
  final String? customerInvoiceNo;
  final String? finalTotal;

  bool get hasCustomerPayable =>
      customerPayable != null && customerPayable!.trim().isNotEmpty;

  double get customerPayableValue =>
      double.tryParse((customerPayable ?? '').replaceAll(',', '')) ?? 0;

  static bool isPositive(final String? value) {
    if (value == null || value.trim().isEmpty) return false;
    return (double.tryParse(value.replaceAll(',', '')) ?? 0) > 0;
  }

  bool get showSection95 =>
      section95Applied == '1' && isPositive(section95Gst);
}

/// Informational GST settings from get_settings. Not used for amounts.
class GstBillingSettings {
  GstBillingSettings({
    this.enabled,
    this.companyGstState,
    this.platformFee,
    this.platformFeeGstPercent,
  });

  factory GstBillingSettings.fromJson(final Map<String, dynamic> json) =>
      GstBillingSettings(
        enabled: json['enabled']?.toString(),
        companyGstState: json['company_gst_state']?.toString(),
        platformFee: json['platform_fee']?.toString(),
        platformFeeGstPercent: json['platform_fee_gst_percent']?.toString(),
      );

  final String? enabled;
  final String? companyGstState;
  final String? platformFee;
  final String? platformFeeGstPercent;
}

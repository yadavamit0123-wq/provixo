import 'package:e_demand/app/generalImports.dart';
import 'package:e_demand/ui/screens/checkout/widgets/chargesTile.dart';
import 'package:flutter/material.dart';

/// GST breakup rows. Renders nothing unless [gstBilling] is present.
class GstBillingChargeRows extends StatelessWidget {
  const GstBillingChargeRows({
    super.key,
    required this.gstBilling,
    this.useBookingLayout = false,
  });

  final GstBilling? gstBilling;
  final bool useBookingLayout;

  @override
  Widget build(final BuildContext context) {
    final GstBilling? gst = gstBilling;
    if (gst == null) return const SizedBox.shrink();

    final List<Widget> rows = [];

    void addRow(final String titleKey, final String amount) {
      if (rows.isNotEmpty || !useBookingLayout) {
        rows.add(const CustomSizedBox(height: 8));
      }
      if (useBookingLayout) {
        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    titleKey.translate(context: context),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: context.colors.textSecondary,
                  ),
                ),
                CustomText(
                  '+ ${amount.priceFormat(context)}',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: context.colors.textPrimary,
                ),
              ],
            ),
          ),
        );
      } else {
        rows.add(
          ChargesTile(
            title: titleKey.translate(context: context),
            value: '+ ${amount.priceFormat(context)}',
            fontSize: 14,
            fontweight: FontWeight.w400,
          ),
        );
      }
    }

    if (GstBilling.isPositive(gst.platformFee)) {
      addRow('platformFee', gst.platformFee!);
    }
    if (GstBilling.isPositive(gst.platformFeeCgst)) {
      addRow('cgst', gst.platformFeeCgst!);
    }
    if (GstBilling.isPositive(gst.platformFeeSgst)) {
      addRow('sgst', gst.platformFeeSgst!);
    }
    if (GstBilling.isPositive(gst.platformFeeIgst)) {
      addRow('igst', gst.platformFeeIgst!);
    }
    if (gst.showSection95) {
      addRow('section95Gst', gst.section95Gst!);
    }
    if ((gst.customerInvoiceNo ?? '').trim().isNotEmpty) {
      if (rows.isNotEmpty || !useBookingLayout) {
        rows.add(const CustomSizedBox(height: 8));
      }
      if (useBookingLayout) {
        rows.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: CustomText(
                    'gstInvoiceNumber'.translate(context: context),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: context.colors.textSecondary,
                  ),
                ),
                CustomText(
                  gst.customerInvoiceNo!,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: context.colors.textPrimary,
                ),
              ],
            ),
          ),
        );
      } else {
        rows.add(
          ChargesTile(
            title: 'gstInvoiceNumber'.translate(context: context),
            value: gst.customerInvoiceNo!,
            fontSize: 14,
            fontweight: FontWeight.w400,
          ),
        );
      }
    }

    if (rows.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );
  }
}

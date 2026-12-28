import 'package:e_demand/data/model/cartModel.dart';
import 'package:e_demand/data/model/gstBillingModel.dart';

class GstBillingHelper {
  static double parseAmount(final String? value) =>
      double.tryParse((value ?? '0').replaceAll(',', '')) ?? 0;

  /// Cart payable before promo. Uses `gst_billing.customer_payable` when present.
  static double cartPayableBeforePromo({
    required final Cart cart,
    required final bool isAtStoreBooked,
  }) {
    final GstBilling? gst = cart.gstBilling;
    if (gst?.hasCustomerPayable == true) {
      return gst!.customerPayableValue;
    }

    final double visitingCharge = isAtStoreBooked
        ? parseAmount(cart.visitingCharges)
        : 0;
    return parseAmount(cart.overallAmount) - visitingCharge;
  }

  static String cartBarAmount(final Cart cartData) {
    final List<Cart> allCarts = [cartData, ...?cartData.otherCarts];
    final bool anyGstPayable = allCarts.any(
      (final Cart cart) => cart.gstBilling?.hasCustomerPayable == true,
    );

    // GST payable must come from gst_billing.customer_payable.
    // total_overall_amount still sums sub_total, so it is used only on the
    // existing GST-OFF cart bar path.
    if (!anyGstPayable) {
      if (cartData.totalOverallAmount?.isNotEmpty ?? false) {
        return cartData.totalOverallAmount!;
      }
      return allCarts
          .fold<double>(
            0,
            (final sum, final cart) => sum + parseAmount(cart.overallAmount),
          )
          .toString();
    }

    return allCarts
        .fold<double>(0, (final sum, final Cart cart) {
          if (cart.gstBilling?.hasCustomerPayable == true) {
            return sum + cart.gstBilling!.customerPayableValue;
          }
          return sum + parseAmount(cart.overallAmount);
        })
        .toString();
  }
}

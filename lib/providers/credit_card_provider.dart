
import 'dart:math';
import 'package:card_ui_dev/core/common_export.dart';

final creditCardProvider =
StateNotifierProvider<CreditCardNotifier, CreditCardData>((ref) {
  return CreditCardNotifier();
});

class CreditCardNotifier extends StateNotifier<CreditCardData> {
  CreditCardNotifier() : super(_initState());

  static CreditCardData _initState() {
    final random = Random();
    final cardBG = [
      "assets/card_bg/1.jpeg",
      "assets/card_bg/2.jpeg",
      "assets/card_bg/6.jpeg",
      "assets/card_bg/22.jpeg",
      "assets/card_bg/13.jpeg",
      "assets/card_bg/24.jpeg",
    ];

    final randomBg = cardBG[random.nextInt(cardBG.length)];
    return CreditCardData(cardBg: randomBg);
  }

  // 🔹 All your update methods stay the same (card number, holder, expiry, etc.)
  void updateCardNumber(String number) {
    state = state.copyWith(cardNumber: number);

    final asset = _detectCardAsset(number);
    state = state.copyWith(cardTypeAsset: asset);
  }

  void updateCardHolder(String holder) {
    state = state.copyWith(cardHolder: holder.toUpperCase());
  }

  void updateExpiryMonth(String month) {
    state = state.copyWith(expiryMonth: month);
  }

  void updateExpiryYear(String year) {
    state = state.copyWith(expiryYear: year);
  }

  void updateCvv(String cvv) {
    state = state.copyWith(cvv: cvv);
  }

  void flipCard(bool flip) {
    state = state.copyWith(isFlipped: flip);
  }

  // --- Card detection logic ---
  String _detectCardAsset(String cardNumber) {
    if (cardNumber.isEmpty) return 'assets/images/visa.png';

    final String trimmed = cardNumber.replaceAll(' ', '').replaceAll('-', '');
    if (trimmed.isEmpty) return 'assets/images/visa.png';

    if (trimmed.startsWith('4')) return 'assets/images/visa.png';
    if (trimmed.length >= 2 && RegExp(r'^5[1-5]').hasMatch(trimmed)) {
      return 'assets/images/mastercard.png';
    }
    if (trimmed.length >= 4) {
      final first4 = int.tryParse(trimmed.substring(0, 4)) ?? -1;
      if (first4 >= 2221 && first4 <= 2720) return 'assets/images/mastercard.png';
    }
    if (trimmed.length >= 2 && RegExp(r'^3[47]').hasMatch(trimmed)) {
      return 'assets/images/amex.png';
    }
    if (trimmed.startsWith('6011') ||
        trimmed.startsWith('65') ||
        (trimmed.length >= 3 && RegExp(r'^64[4-9]').hasMatch(trimmed))) {
      return 'assets/images/discover.png';
    }
    if (trimmed.startsWith('9792')) return 'assets/images/troy.png';

    return 'assets/images/visa.png';
  }
}




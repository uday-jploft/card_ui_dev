class CreditCardData {
  final String cardNumber;
  final String cardHolder;
  final String expiryMonth;
  final String expiryYear;
  final String cvv;
  final bool isFlipped;
  final String cardTypeAsset;
  final String cardBg;

  CreditCardData({
    this.cardNumber = '',
    this.cardHolder = '',
    this.expiryMonth = '',
    this.expiryYear = '',
    this.cvv = '',
    this.isFlipped = false,
    this.cardTypeAsset = 'assets/images/visa.png',
    this.cardBg = 'assets/card_bg/1.jpeg',
  });

  CreditCardData copyWith({
    String? cardNumber,
    String? cardHolder,
    String? expiryMonth,
    String? expiryYear,
    String? cvv,
    bool? isFlipped,
    String? cardTypeAsset,
    String? cardBg,
  }) {
    return CreditCardData(
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolder: cardHolder ?? this.cardHolder,
      expiryMonth: expiryMonth ?? this.expiryMonth,
      expiryYear: expiryYear ?? this.expiryYear,
      cvv: cvv ?? this.cvv,
      isFlipped: isFlipped ?? this.isFlipped,
      cardTypeAsset: cardTypeAsset ?? this.cardTypeAsset,
      cardBg: cardBg ?? this.cardBg,
    );
  }

  String get formattedCardNumber {
    if (cardNumber.isEmpty) return '#### #### #### ####';

    String formatted = '';
    String cleanNumber = cardNumber.replaceAll(' ', '');

    for (int i = 0; i < 16; i++) {
      if (i % 4 == 0 && i > 0) formatted += ' ';

      if (i < cleanNumber.length) {
        if (i < 4) {
          formatted += cleanNumber[i];
        }
        else if (i >= 12) {
          formatted += cleanNumber[i];
        }
        else {
          formatted += '*';
        }
      } else {
        formatted += '#';
      }
    }

    return formatted;
  }

  String get formattedExpiry {
    if (expiryMonth.isEmpty && expiryYear.isEmpty) return 'MM/YY';
    return '${expiryMonth.padLeft(2, '0')}/${expiryYear.padLeft(2, '0')}';
  }
}
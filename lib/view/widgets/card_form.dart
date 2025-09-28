import 'package:card_ui_dev/core/common_export.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CreditCardForm extends ConsumerWidget {
  final TextEditingController cardNumberController;
  final TextEditingController cardHolderController;
  final TextEditingController cvvController;
  final FocusNode cardNumberFocus;
  final FocusNode cardHolderFocus;
  final FocusNode cvvFocus;

  const CreditCardForm({
    super.key,
    required this.cardNumberController,
    required this.cardHolderController,
    required this.cvvController,
    required this.cardNumberFocus,
    required this.cardHolderFocus,
    required this.cvvFocus,
  });

  InputDecoration _inputDecoration(String hint, {String? errorText}) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.grey.shade50,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.blue, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red, width: 1.5),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red, width: 2),
    ),
    errorText: errorText,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardData = ref.watch(creditCardProvider);
    final isSubmitting = ref.watch(_isSubmittingProvider);
    final currentYear = DateTime.now().year;
    final currentMonth = DateTime.now().month;
    final selectedYear = cardData.expiryYear.isNotEmpty ? int.parse('20${cardData.expiryYear}') : currentYear;

    // Generate valid months based on selected year
    final availableMonths = selectedYear == currentYear
        ? List.generate(12 - currentMonth + 1, (i) => (currentMonth + i).toString().padLeft(2, '0'))
        : List.generate(12, (i) => (i + 1).toString().padLeft(2, '0'));

    // Validation
    final cardNumberError = cardData.cardNumber.replaceAll(' ', '').length < 16
        ? 'Enter a valid 16-digit card number'
        : null;
    final cardHolderError = cardHolderController.text.trim().isEmpty
        ? 'Name required'
        : cardHolderController.text.trim().length < 3
        ? 'Enter full name'
        : null;
    final cvvError = cardData.cvv.length < 3 ? 'Enter a valid CVV' : null;
    final expiryError = cardData.expiryMonth.isEmpty || cardData.expiryYear.isEmpty
        ? 'Select a valid expiry date'
        : null;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Number
          const Text(
            'Card Number',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            semanticsLabel: 'Card Number',
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: TextFormField(
              controller: cardNumberController,
              focusNode: cardNumberFocus,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
                CardNumberInputFormatter(),
              ],
              onChanged: (value) {
                final cleaned = value.replaceAll(' ', '');
                ref.read(creditCardProvider.notifier).updateCardNumber(cleaned);
                if (cleaned.length == 16) {
                  FocusScope.of(context).requestFocus(cardHolderFocus);
                }
              },
              decoration: _inputDecoration('4323 3445 5677 8886', errorText: cardNumberError),
            ),
          ),
          const SizedBox(height: 20),

          // Card Holder
          const Text(
            'Card Holder',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            semanticsLabel: 'Card Holder',
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: TextFormField(
              controller: cardHolderController,
              focusNode: cardHolderFocus,
              textCapitalization: TextCapitalization.characters,
              maxLength: 26,
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]"))],
              onChanged: (value) {
                final cleaned = value.replaceAll(RegExp(r'\s+'), ' ').trim();
                if (cleaned.length <= 26) {
                  ref.read(creditCardProvider.notifier).updateCardHolder(cleaned);
                }
                if (cleaned.length >= 3) {
                  FocusScope.of(context).requestFocus(cvvFocus);
                }
              },
              decoration: _inputDecoration('DEMO USER', errorText: cardHolderError).copyWith(
                counterText: '',
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Expiry & CVV
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Expiration Date',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      semanticsLabel: 'Expiration Date',
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Flexible(
                          child: DropdownButtonFormField<String>(
                            isExpanded: true,
                            decoration: _inputDecoration('MM', errorText: expiryError),
                            items: availableMonths
                                .map((month) => DropdownMenuItem(
                              value: month,
                              child: Text(month),
                            ))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                ref.read(creditCardProvider.notifier).updateExpiryMonth(value);
                                FocusScope.of(context).nextFocus();
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: DropdownButtonFormField<String>(
                            isExpanded: true,
                            decoration: _inputDecoration('YY', errorText: expiryError),
                            items: List.generate(20, (i) => (currentYear + i).toString().substring(2))
                                .map((year) => DropdownMenuItem(
                              value: year,
                              child: Text(year),
                            ))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                ref.read(creditCardProvider.notifier).updateExpiryYear(value);
                                // Reset month if selecting current year to ensure valid month selection
                                if (value == currentYear.toString().substring(2)) {
                                  ref.read(creditCardProvider.notifier).updateExpiryMonth('');
                                }
                                FocusScope.of(context).requestFocus(cvvFocus);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CVV',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      semanticsLabel: 'CVV',
                    ),
                    const SizedBox(height: 8),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: TextFormField(
                        controller: cvvController,
                        focusNode: cvvFocus,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        obscuringCharacter: '•',
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        onChanged: (value) => ref.read(creditCardProvider.notifier).updateCvv(value),
                        decoration: _inputDecoration('•••', errorText: cvvError),
                        onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: cardNumberError == null &&
                  cardHolderError == null &&
                  cvvError == null &&
                  expiryError == null &&
                  !isSubmitting
                  ? () async {
                ref.read(_isSubmittingProvider.notifier).state = true;
                await Future.delayed(const Duration(seconds: 2)); // Simulate async submission
                cardNumberController.clear();
                cardHolderController.clear();
                cvvController.clear();
                ref.read(creditCardProvider.notifier).state = CreditCardData();
                FocusScope.of(context).unfocus();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Card details submitted successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
                ref.read(_isSubmittingProvider.notifier).state = false;
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 2,
              ),
              child: isSubmitting
                  ? const SpinKitThreeBounce(
                color: Colors.white,
                size: 24,
              )
                  : const Text(
                'Submit',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                semanticsLabel: 'Submit card details',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Card Number Formatter
class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll(' ', '');
    if (text.length > 16) text = text.substring(0, 16);

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(text[i]);
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

// Provider for submit button state
final _isSubmittingProvider = StateProvider<bool>((ref) => false);
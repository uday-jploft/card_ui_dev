import 'package:card_ui_dev/core/common_export.dart';

class CreditCardBack extends ConsumerWidget {
  const CreditCardBack({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardData = ref.watch(creditCardProvider);

    return Container(
      width: 350,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(cardData.cardBg),
          opacity: 0.9,
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Magnetic Stripe
          Positioned(
            left: 0,
            right: 0,
            top: 30,
            child: Container(
              height: 40,
              color: Colors.black,
            ),
          ),
          // CVV Label
          const Positioned(
            right: 24,
            top: 80,
            child: Text(
              'CVV',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // CVV Section
          Positioned(
            right: 24,
            top: 100,
            child: Container(
              width: 60,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _buildAnimatedText(
                    cardData.cvv.isEmpty ? 'CVV' : cardData.cvv,
                    14,
                    FontWeight.bold,
                    1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAnimatedText(String text, double fontSize, FontWeight fontWeight, double letterSpacing) {
    final characters = text.split('');
    return characters.asMap().entries.map((entry) {
      final index = entry.key;
      final char = entry.value;
      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.5),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
        layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
          return Stack(
            alignment: Alignment.center,
            children: [
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          );
        },
        child: Text(
          char,
          key: ValueKey('$char-$index-$fontSize'),
          style: TextStyle(
            color: Colors.black,
            fontSize: fontSize,
            fontWeight: fontWeight,
            letterSpacing: letterSpacing,
          ),
        ),
      );
    }).toList();
  }
}
import 'package:card_ui_dev/core/common_export.dart';

class CreditCardFront extends ConsumerWidget {
  const CreditCardFront({super.key});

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
          Positioned(
            left: 18,
            top: 30,
            child: Image.asset(
              width: 60,
              height: 35,
              "assets/images/chip.png",
            ),
          ),
          Positioned(
            right: 24,
            top: 24,
            child: Image.asset(
              width: 80,
              height: 40,
              cardData.cardTypeAsset,
            ),
          ),
          Positioned(
            left: 24,
            top: 100,
            child: Row(
              children: _buildAnimatedText(cardData.formattedCardNumber, 18, FontWeight.w900, 2),
            ),
          ),
          Positioned(
            left: 24,
            bottom: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Card Holder',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: _buildAnimatedText(
                    cardData.cardHolder.isEmpty ? 'FULL NAME' : cardData.cardHolder,
                    14,
                    FontWeight.w600,
                    1,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 24,
            bottom: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Expires',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: _buildAnimatedText(
                    cardData.formattedExpiry,
                    14,
                    FontWeight.w500,
                    1,
                  ),
                ),
              ],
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
            color: Colors.white,
            fontSize: fontSize,
            fontWeight: fontWeight,
            letterSpacing: letterSpacing,
            fontFamily: 'Courier New',
          ),
        ),
      );
    }).toList();
  }
}
import 'package:card_ui_dev/core/common_export.dart';


class CreditCardScreen extends ConsumerStatefulWidget {
  const CreditCardScreen({super.key});

  @override
  ConsumerState<CreditCardScreen> createState() => _CreditCardScreenState();
}

class _CreditCardScreenState extends ConsumerState<CreditCardScreen>
    with TickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _cvvController = TextEditingController();

  final _cardNumberFocus = FocusNode();
  final _cardHolderFocus = FocusNode();
  final _cvvFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    _flipController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _flipAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOut,
    ));

    _cvvFocus.addListener(() {
      if (_cvvFocus.hasFocus) {
        ref.read(creditCardProvider.notifier).flipCard(true);
        _flipController.forward();
      } else {
        ref.read(creditCardProvider.notifier).flipCard(false);
        _flipController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _flipController.dispose();
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _cvvController.dispose();
    _cardNumberFocus.dispose();
    _cardHolderFocus.dispose();
    _cvvFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F4FD),
      appBar: AppBar(
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text('Credit Card Form'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Animated Credit Card
            AnimatedBuilder(
              animation: _flipAnimation,
              builder: (context, child) {
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(_flipAnimation.value * 3.14159),
                  child: _flipAnimation.value < 0.5
                      ?  CreditCardFront()
                      : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(3.14159),
                    child: const CreditCardBack(),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            // Form Fields
            CreditCardForm(
              cardNumberController: _cardNumberController,
              cardHolderController: _cardHolderController,
              cvvController: _cvvController,
              cardNumberFocus: _cardNumberFocus,
              cardHolderFocus: _cardHolderFocus,
              cvvFocus: _cvvFocus,
            ),
          ],
        ),
      ),
    );
  }
}
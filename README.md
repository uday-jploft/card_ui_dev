# 💳 Credit Card UI (Flutter + Riverpod)

A modern **credit card form UI** built with **Flutter** and **Riverpod** for state management.  
This project demonstrates clean UI practices, form validation, state handling, and custom input formatters (e.g., card number formatter, CVV, and name validation).

---

## ✨ Features
- 🖊️ **Credit Card Input Form**
    - Card Number with custom formatter (`1234 5678 9012 3456`)
    - Card Holder Name (auto uppercase, no numbers, trimmed spaces)
    - Expiration Date (Month & Year dropdowns)
    - CVV field (masked with `•`)
- 🎨 **Polished UI**
    - Clean and minimal card form design
    - Consistent spacing, shadows, and rounded corners
    - Dropdowns styled to avoid overflow issues
- ✅ **Validation & State**
    - Validates card number, name, expiry, and CVV
    - Uses **Riverpod** for state management
    - Clears form & resets provider after successful submit
- 📱 **Production-Ready**
    - Responsive design
    - Error handling
    - Proper focus management (auto-focus next field)

---

## 📂 Project Structure

lib/
│── core/
│ ├── card_painter.dart # Custom painter for card design
│ └── common_export.dart # Shared exports
│
│── models/
│ └── card_data_model.dart # Data model for card details
│
│── providers/
│ └── credit_card_provider.dart # Riverpod provider for state
│
│── view/
│ └── widgets/
│ ├── card_back.dart # Backside of the credit card
│ ├── card_front.dart # Frontside of the credit card
│ ├── card_form.dart # Input form for card details
│ └── credit_card_screen.dart # Main screen with UI integration
│
└── main.dart # App entry point


---

## 🚀 Getting Started

### 1️⃣ Clone the repository
```bash
git clone https://github.com/your-username/card_ui_dev.git
cd card_ui_dev
flutter pub get
flutter run

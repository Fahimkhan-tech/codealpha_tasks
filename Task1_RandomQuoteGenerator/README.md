# CodeAlpha_RandomQuoteGenerator 📱

A clean, minimal **Random Quote Generator** app built with **Flutter**, developed as part of the **CodeAlpha App Development Internship**.

## ✨ Features

- 🎲 Displays a **random quote automatically** when the app opens
- 🔄 **"New Quote"** button shows a different quote on each click (never repeats the same quote twice in a row)
- 📝 Each quote clearly displays the **quote text** and **author name**
- 🎨 Clean, minimal UI with smooth fade/slide transition animation between quotes
- 🌗 Light and dark mode support (Material 3 design)

## 🛠️ Tech Stack

- **Flutter** (Dart)
- No external state management or backend — lightweight and fast

## 📂 Project Structure

```
lib/
├── main.dart                  # App entry point & theming
├── models/
│   └── quote.dart             # Quote data model (text + author)
├── data/
│   └── quotes_data.dart       # Static list of quotes
├── screens/
│   └── home_screen.dart       # Main screen with random quote logic
└── widgets/
    └── quote_card.dart        # Animated card that displays the quote
```

## 🚀 Getting Started

1. Make sure you have [Flutter installed](https://docs.flutter.dev/get-started/install).
2. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/CodeAlpha_RandomQuoteGenerator.git
   cd CodeAlpha_RandomQuoteGenerator
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```
   Or, to run in Chrome:
   ```bash
   flutter config --enable-web
   flutter create .
   flutter pub get
   flutter run -d chrome
   ```

## 📸 Demo

_Add a screen recording / GIF here before posting to LinkedIn._

## 🎓 About

This project was built for **Task 2: Random Quote Generator** under the **App Development** track of the **CodeAlpha Internship Program**.

---

#codealpha #flutter #appdevelopment #internship

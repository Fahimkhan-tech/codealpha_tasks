# CodeAlpha_FlashcardQuizApp 📱

A simple, clean **Flashcard Quiz App** built with **Flutter**, developed as part of the **CodeAlpha App Development Internship**.

## ✨ Features

- 🃏 Each flashcard shows a **question** on the front and an **answer** on the back
- 👆 Tap the card or press **Show Answer / Hide Answer** to flip between them (smooth 3D flip animation)
- ⬅️➡️ Navigate between cards using **Next** and **Previous** buttons
- ➕ **Add** new flashcards
- ✏️ **Edit** existing flashcards
- 🗑️ **Delete** flashcards (with confirmation)
- 💾 Flashcards persist locally on the device using `shared_preferences`
- 🎨 Clean, minimal Material 3 UI with light/dark mode support

## 🛠️ Tech Stack

- **Flutter** (Dart)
- `shared_preferences` — local persistence
- `uuid` — unique flashcard IDs

## 📂 Project Structure

```
lib/
├── main.dart                          # App entry point & theming
├── models/
│   └── flashcard.dart                 # Flashcard data model
├── services/
│   └── flashcard_storage.dart         # Local storage (load/save flashcards)
├── screens/
│   ├── home_screen.dart               # Main quiz screen (flip, next/prev, add/edit/delete)
│   └── add_edit_flashcard_screen.dart # Form for adding/editing a flashcard
└── widgets/
    └── flip_card.dart                 # Reusable animated flip-card widget
```

## 🚀 Getting Started

1. Make sure you have [Flutter installed](https://docs.flutter.dev/get-started/install).
2. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/CodeAlpha_FlashcardQuizApp.git
   cd CodeAlpha_FlashcardQuizApp
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 📸 Demo

_Add a screen recording / GIF here before posting to LinkedIn._

## 🎓 About

This project was built for **Task 1: Flashcard Quiz App** under the **App Development** track of the **CodeAlpha Internship Program**.

---

#codealpha #flutter #appdevelopment #internship

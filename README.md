<!DOCTYPE html>
<html lang="en">
<body>

<div>
  <h1>My Vocab </h1>
  <p>A <strong>Flutter-based fully offline, vocabulary learning app</strong> designed to help users improve their English vocabulary through interactive word guessing and scoring feature.</p>

  <h2>Features</h2>
  
  <h3>Splash Screen</h3>
  <ul>
    <li>Simple entry screen with a <strong>“Play”</strong> button</li>
  </ul>

  <h3>Home Screen</h3>
  <ul>
    <li>Random word generator</li>
    <li>Guess input field</li>
    <li>Score tracking:
      <ul>
        <li>Score</li>
        <li>Max Score</li>
      </ul>
    </li>
  </ul>

  <h3>Game Mechanics</h3>
  <ul>
    <li>Users guess the meaning of a word</li>
    <li>Submit answers to track performance</li>
    <li>Score updates dynamically</li>
  </ul>

  <h3>❤️ Favorites System</h3>
  <ul>
    <li>Save words for later review</li>
  </ul>

  <h3>Next Word</h3>
  <ul>
    <li>Quickly move to a new word</li>
  </ul>

  <h3>Hints</h3>
  <ul>
    <li>Helpful clue "Length of the word" is shown before guessing</li>
  </ul>

  <h3>Definition Display</h3>
  <ul>
    <li>Uses the <strong>second definition</strong> to avoid revealing the word directly</li>
  </ul>

  <h2>Tech Stack</h2>
  <ul>
    <li><strong>Framework:</strong> Flutter</li>
    <li><strong>Language:</strong> Dart</li>
    <li><strong>Packages Used:</strong>
      <ul>
        <li><code>english_words</code> – random word generation</li>
        <li><code>http</code> – API requests</li>
      </ul>
    </li>
  </ul>

  <h2>API Used</h2>
  <p>Definitions are fetched from:</p>
  <code>http://api.dictionaryapi.dev/api/v2/entries/en/&lt;word&gt;</code>

  <ul>
    <li>Provides word meanings and details</li>
    <li>Can be extended with better error handling in future</li>
  </ul>

  <h2>App Structure</h2>
<pre>
lib/
├── models/
│   └── app_state.dart
├── pages/
│   ├── base_page.dart
│   ├── favorite_page.dart
│   ├── generator_page.dart
│   ├── home_page.dart
│   └── splash_page.dart
├── widgets/
│   ├── definition_box.dart
│   ├── guess_field.dart
│   └── score_card.dart
├── colors.dart
└── main.dart
</pre>

  <h2>How It Works</h2>
  <ol>
    <li>App starts with splash screen</li>
    <li>User clicks <strong>Play Button</strong></li>
    <li>A random word is generated</li>
    <li>User reads hint + definition and enters guess</li>
    <li>Score updates based on correctness</li>
    <li>User can save favorites or move to next word(on moving to next word the max score remains, but the score resets to zero)</li>
  </ol>

  
<h2>📸 Screenshots</h2>
<p>
  <img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/ca74350a-c6f4-41f7-8eaf-d70fc4398642" />
  <img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/67027b6c-7257-4dc5-b3ba-5b135e5ce5b3" />
  <img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/c37c0244-ff4d-4e87-9184-03cee95ab00e" />
  <img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/1ad782bd-d0b6-4bb2-8f25-9138ae1eff00" />

</p>

  <h2>How to Run the Project</h2>

<h3>Prerequisites</h3>
<ul>
  <li>Flutter SDK installed</li>
  <li>Android Emulator or Physical Device</li>
</ul>

<h3>Steps</h3>
<pre>
flutter pub get
flutter run
</pre>

<h3>Build Release APK</h3>
<pre>
flutter clean
flutter build apk --release
</pre>

  <h2>Future Improvements</h2>
  <ul>
    <li>Multiple difficulty levels</li>
    <li>Local database for favorites</li>
    <li>Online support (word of the day feature) </li>
    <li>Progress analytics</li>
  </ul>

  <h2>Author</h2>
  <p><strong>Mohammad Rashid</strong></p>
  
</div>

</body>
</html>

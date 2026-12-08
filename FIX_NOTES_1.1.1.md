# Fix notes — 1.1.1

- Fixed the Chinese zodiac widget test to match the app's default Khmer locale (`កណ្តុរ`) and added an English-locale assertion (`Rat`). The reading engine already localized the animal name correctly; the previous test incorrectly expected English while the store defaulted to Khmer.
- Added Android emulator setup instructions. This source archive does not contain generated Android/iOS native platform folders; run `flutter create --platforms=android,ios .` once from the project root before running on an emulator.
- The Flutter Material import deprecation remains an informational SDK notice. It was not replaced automatically because that may require a package/API migration and is not the cause of the failing test.

Verification in this build environment: source and ZIP structure were inspected, but Flutter SDK is not installed here, so `flutter analyze`, `flutter test`, and Android runtime execution could not be run. Please run the commands locally and share any new output.

# Android emulator setup

This source archive does not include generated native `android/` or `ios/` folders. Generate them once from this project root with Flutter installed:

```powershell
flutter create --platforms=android,ios .
flutter pub get
```

Then in Android Studio:
1. Open **Tools > Device Manager**.
2. Create an Android Virtual Device (AVD), if none exists.
3. Press the Play button to start the emulator and wait for Android to finish booting.
4. In the project terminal run `flutter devices`. The emulator should appear as an Android device.
5. Run `flutter run` (or `flutter run -d <device-id>` using the ID shown by `flutter devices`).

If no emulator appears, run `flutter doctor -v`, confirm Android SDK and Android SDK Command-line Tools are installed in Android Studio > SDK Manager, and accept licenses with `flutter doctor --android-licenses`.

A Windows desktop or Chrome/Edge browser being listed does not mean an Android device is connected.

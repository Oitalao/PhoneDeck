**English** | [Português (Brasil)](README.pt-BR.md)

# PhoneDeck

*Formerly called Italophone.*

Use your computer's mouse and keyboard on your Android phone, hear the phone's sound on the computer and see its screen in a window. Everything goes through the USB cable.

Move the mouse past the edge of the screen, on the side where the phone is, and the pointer shows up on the phone. The keyboard types on the phone too. Move the pointer back and it returns to the computer.

The program is in Portuguese (Brazil).

## Download

**[Download the Windows installer](https://github.com/Oitalao/PhoneDeck/releases/latest/download/PhoneDeck-setup.exe)**

The phone app installs itself through the cable. If you want to install it by hand, download [PhoneDeck.apk](https://github.com/Oitalao/PhoneDeck/releases/latest/download/PhoneDeck.apk) (all files are on the [downloads page](https://github.com/Oitalao/PhoneDeck/releases/latest)).

PhoneDeck checks for new versions by itself. When there is one, a message appears next to the clock: click it and the update installs, keeping your settings.

## What you need

- A computer with Windows 10 or 11.
- A phone with Android 11 or newer.
- A USB cable that carries data (some cables only charge).

## First time, step by step

1. **Install PhoneDeck on the computer.** Open the installer and keep clicking "Next" ("Avançar"). It does not ask for an administrator password. PhoneDeck sits next to the Windows clock.
2. **Turn on "Developer options" on the phone.** Open *Settings > About phone* and tap *Build number* 7 times (on some phones it is under *Software information*). A message says "You are now a developer".
3. **Turn on "USB debugging".** Open *Settings > System > Developer options* and turn on *USB debugging*.
   - Xiaomi, Redmi or Poco phones: also turn on *USB debugging (Security settings)*.
4. **Plug in the cable.** The phone asks "Allow USB debugging?". Check *Always allow from this computer* and tap *Allow*.
5. Done. The icon next to the clock turns green and the pointer can go to the phone.

If the phone asks you to pick a USB mode (file transfer, photos), you don't need to pick anything.

## How to use

- **Mouse and keyboard:** by default the phone sits to the right of the rightmost screen. To change it, double-click the icon next to the clock (*Organizar telas*, "Arrange screens"): drag the phone to the right side and adjust the pointer speed.
- **Sound:** the phone's sound plays on the computer while the cable is plugged in. Turn it on or off in the icon's menu.
- **Phone screen:** in the icon's menu, *Mostrar a tela do celular* ("Show the phone screen"). Closing that window does not close PhoneDeck.
- **Clipboard:** copy on either side and paste on the other.
- **Keyboard shortcuts:** with the pointer on the phone, a key combination can open an app or do an action (back, home, screenshot, Wi-Fi...). Set them up in *Configurar atalhos...* ("Set up shortcuts").
- **Volume and media keys:** while the pointer is on the phone, they go to the phone.
- **More than one phone on the cable:** pick which one to use in *Celular* ("Phone"), in the icon's menu.

## Common problems

- **The icon does not turn green.** Check that USB debugging is on and that you tapped *Allow* on the phone. Try another cable: many only charge. If Windows does not recognize the phone, install the maker's USB driver (Samsung, Motorola, Xiaomi...).
- **Some app complains about USB debugging** (banking or government apps). Turn *USB debugging* off while you use that app and back on afterwards. PhoneDeck does not work without it.
- **No sound.** Sound needs Android 11 or newer, and some apps do not allow their sound to be captured.

## How it works

- On the computer, PhoneDeck notices the mouse pushing against the edge of the screen and sends the movements through the cable.
- On the phone, a small program creates a "real" mouse and keyboard (through Android's `/dev/uhid`, with the USB debugging permission), so the pointer is Android's own.
- Sound and screen come from [scrcpy](https://github.com/Genymobile/scrcpy), which is included in the installer.

## For developers

- `host/`: the Windows program (C#, a single file). Build with `build.cmd`, using the .NET Framework compiler that comes with Windows.
- `servidor/`: the program that runs on the phone through USB debugging (Java). Build with `build.ps1` (Android SDK and JDK 17).
- `android/`: the phone app (Kotlin) that reports when the pointer reaches the edge. Build with `gradlew assembleRelease`.
- `instalador/` and `publicar.ps1`: build the installer with [Inno Setup](https://jrsoftware.org/isinfo.php).

Internal names (`Italophone.exe`, the install folder, the Android package `br.italo.italophone`) keep the old name so new versions install over old ones and keep their settings.

## Credits

Made by Ítalo Sêne, with help from Claude (Anthropic), Codex (OpenAI) and Antigravity (Google).

MIT License. The bundled scrcpy has its own license (Apache 2.0).

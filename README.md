# Xylophone • Seven touchscreen notes

This early UIKit app turns a button tag into a sound. Each key selects one bundled WAV file, and AVFoundation plays the selected note.

## How it works

Open [the Xcode project](Xylophone.xcodeproj). Follow the seven buttons in [Main.storyboard](Xylophone/Base.lproj/Main.storyboard) to [the player](Xylophone/%20VIewController.swift). The original controller filename starts with a space.

Run the target on a compatible simulator and tap from left to right. Each button should play its own pitch. A missing resource now returns safely, and playback starts only after the audio player initializes.

## Offline check

```sh
swiftc -frontend -parse Xylophone/*.swift
```

## Results and limits

The Swift sources parse and the bundle contains note1.wav through note7.wav. The syntax check cannot establish audio output or compatibility with a current deployment target.

# Xylophone · Seven touchscreen notes

This early UIKit app turns a button tag into a sound. Each key selects one bundled WAV file, and AVFoundation plays the selected note.

This was my first iOS app. An instrument gave me a direct way to learn the relationship between a storyboard connection, a Swift action and a bundled resource. A wrong connection is immediately audible when the same key plays twice.

## Follow one key

A tap supplies a button tag. The controller uses the tag to choose the matching note resource, creates an audio player and starts playback. For example, the bundle contains `note3.wav` for the third numbered sound.

A useful debugging sequence is to separate three questions. Did the button call its action? Did the selected resource exist? Did the player start? A silent key can have a different cause at each step.

## Implementation

Open [the Xcode project](Xylophone.xcodeproj). Follow the seven buttons in [Main.storyboard](Xylophone/Base.lproj/Main.storyboard) to [the player](Xylophone/%20VIewController.swift). The original controller filename starts with a space.

Run the target on a compatible simulator and tap from left to right. Each button should play its own pitch. A missing resource now returns safely, and playback starts only after the audio player initializes.

## Local check

```sh
swiftc -frontend -parse Xylophone/*.swift
```

## Verification and limits

The Swift sources parse and the bundle contains note1.wav through note7.wav. The syntax check cannot establish audio output or compatibility with a current deployment target.

For a listening test, alternate two neighboring keys, then play the full sequence. This catches a swapped mapping that a count of seven files would miss.

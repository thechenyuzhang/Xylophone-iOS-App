# Xylophone · Seven keys, one Swift action

This was my first iOS app. An instrument gave me a quick way to learn UIKit. If two neighboring keys played the same note, I could hear a wiring mistake that would be easy to miss in a storyboard.

## Follow the third key

```text
Key3 → touchUpInside → notePressed → tag 3 → note3.wav → AVAudioPlayer
```

The [seven storyboard buttons](Xylophone/Base.lproj/Main.storyboard#L24-L70) share one action. [The Swift controller](Xylophone/%20VIewController.swift) uses each button's tag to build a resource name such as [note3.wav](Xylophone/note3.wav). It returns early if the file is missing and starts playback only after the audio player initializes.

That saved seven nearly identical handlers. It also made matching tags and filenames part of the design. The sources parse and all seven WAVs are present. A listening test is still needed to catch swapped pitches or perceptible delay.

Other early UIKit exercises cover motion in [Magic 8 Ball](https://github.com/thechenyuzhang/Magic-8-Ball-iOS-App-) and paired draws in [Dicee](https://github.com/thechenyuzhang/Dicee-iOS-App).

<details>
<summary>Open in Xcode and check Swift syntax</summary>

Open [the Xcode project](Xylophone.xcodeproj) in a compatible environment. Alternate neighboring keys, then play the full sequence. If a key is silent, check its action, resource lookup and player initialization in that order. The original controller filename begins with a space.

```sh
swiftc -frontend -parse Xylophone/*.swift
```

This checks Swift syntax only. Audio playback and current deployment-target compatibility remain unverified. The original controller credits Angela Yu and London App Brewery.

</details>

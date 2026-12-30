+++
title = "Dictula: tap, talk, paste"
date = 2026-12-30
description = "I wanted Telegram's voice-to-text in every other app. Dictula is that, offline, in Persian and English. I wrote it in Blood."
[taxonomies]
tags = ["android", "open-source"]
+++

I wanted Telegram's voice messages to work outside Telegram. Dictula is a small Android app that gives you a bubble: tap it, talk in Persian or English, and the text ends up on your clipboard.

## How it works

TinyASR does the speech recognition on the phone. You can mix the two languages in one recording, as long as you pause where the language changes; the app stops when you stop talking and copies the text. History keeps text only, for a week, and you can turn it off. The app asks for no network permission, so there's nothing it could send.

## Written in Blood

The app is written in Blood, a pre-alpha language that changes often. It draws the whole interface itself. Java is only there for the parts Android insists on, like the microphone and the notification. The build skips Gradle and calls the SDK tools directly.

[The code is on GitHub.](https://github.com/Arshia-r-m/dictula)

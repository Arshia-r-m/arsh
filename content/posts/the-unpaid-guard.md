+++
title = "The Unpaid Guard"
date = 2026-12-28
description = "How a dusty old laptop cured my house anxiety. Mostly."
[taxonomies]
tags = ["self-hosting", "open-source"]
+++

At 08:55 I leave the house and feel great. At 08:57 I wonder if I locked the door. By dinner I'm with friends, but in my head I'm walking through every room. The real problem wasn't burglars. It was not knowing.

A neighbour would learn my schedule. A dog needs a babysitter too. A cloud camera puts your living room on someone else's computers and turns into a brick if the company folds.

So I hired a guard: Gerald, a dusty old laptop I don't pay.

## How Gerald works

Gerald watches through a webcam: go2rtc brings the stream in, the watcher runs in Docker Compose, and OpenVINO looks for people on the laptop itself. Frames are discarded. Only the alert leaves the house, photo or text, through a Telegram bot to my phone and the housemates I've approved.

## What it's worth

My housemates and I can ask for a look from our phones, and we all get every alert. Anyone I approve can switch Gerald off, and he tells everyone who did it. An old laptop got a job; there's no subscription. He isn't watching all the time, he can't see in the dark, and he can't tell me whether I locked the door. He's a way to check in, not a security system.

[House Watch is open source.](https://github.com/Arshia-r-m/house-watch)

Now I only worry about normal things. Like the oven. Gerald can't help with the oven. Yet.

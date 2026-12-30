+++
title = "Waystone and Hashstone: two plans for the day secp256k1 breaks"
date = 2026-12-30
description = "Two December proposals agree on almost everything except one question: may Bitcoin's current curve still be used on its own?"
[taxonomies]
tags = ["bitcoin", "cryptography"]
+++

Earlier this month, two groups of Bitcoin developers published plans for the same thing: a new kind of address whose signatures don't depend on the cryptography a quantum computer is expected to break. They agree on the address, on the new signature schemes, and on the point of the exercise. They disagree on one question, and it's the one worth understanding: may you still spend with the curve Bitcoin uses today?

## What both plans do

Both add an output type called P2MR, from BIP 360. Coins are locked to a tree of spending conditions, and your public key stays hidden until you spend. The scripts build on Taproot's.

A key in that tree can be one of three things. P-521, a bigger elliptic curve: small signatures, not quantum-safe, a larger safety margin. SHRINCS, a hash-based scheme from BIP 363 whose security rests only on SHA-256: quantum-safe, with signatures from about 550 to almost 6,000 bytes. Or both at once, so a thief has to break two schemes instead of one.

Neither plan has an activation date. Both are proposals.

## The one difference

[Waystone](https://delvingbitcoin.org/t/waystone-bitcoin-cryptography-upgrade-proposal/3789) (Pieter Wuille and co-authors, 17 December) has no option for secp256k1 on its own. Every key must include P-521, SHRINCS, or both. Today's curve can be added on top, never alone. Their reasoning: a proposal whose purpose is stronger cryptography fails if broad adoption still relies on 256-bit elliptic curves. The promise is also observable. Any address starting with `bc1z` means "safe against a weakened secp256k1", so anyone can count on chain how many coins have moved to stronger cryptography.

[Hashstone](https://delvingbitcoin.org/t/hashstone-hashcover-p-521/3835) (James O'Beirne and co-authors, 19 December) keeps secp256k1 alone, with a P-521 or SHRINCS path in reserve. If you don't reuse an address, you keep spending as you do today, and the reserve path is there if the old curve breaks. Their reasoning: nobody knows of a weakness in secp256k1, the choice should be the holder's, small signatures matter for payment channels and small balances, and keeping the old curve in the new address type means a future consensus can't retire it by accident.

Matt Corallo, a Waystone co-author, answered in Hashstone's own thread: a reserve path protects a coin only while its public key stays secret, and Bitcoin today shares public keys in many ways, from hardware wallets to watch-only wallets.

## Where it stands

Both sides moved in the first week. Waystone dropped its "tripwire", a switch that would have turned P-521 off if the hash-based scheme didn't arrive. Hashstone added P-521. What's left is the question above.

## The series

I made [Bitcoin vs Quantum](https://www.youtube.com/playlist?list=PLPb-aPFFjSIE) to get to this point from zero. Episodes 1 to 4 cover what a quantum computer can break, which coins are already exposed, BIP 360 and hash-based signatures. [Episode 5](https://www.youtube.com/watch?v=2YC8cyAc2kc) covers Waystone; [episode 6](https://www.youtube.com/watch?v=XpZ86IpVxTw) covers Hashstone.


Sources: the two Delving Bitcoin posts linked above, [BIP 360](https://github.com/bitcoin/bips/blob/master/bip-0360.mediawiki) and [BIP 363](https://github.com/bitcoin/bips/pull/2407).

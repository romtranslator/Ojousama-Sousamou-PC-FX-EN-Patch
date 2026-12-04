----------------------------
Debutante Detective Corps (Ojousama Sousamou) (PC-FX)
お嬢様捜査網
============================

English Translation Patch
Public Beta 1 (V287)
Release date: December 4, 2026
Website: https://mattsmessyroom.com/projects/ojousama-sousamou/

Credits:
Filler: Translation, graphics, editing, playtesting.
Codex (AI): Technical implementation, script insertion, editing, additional translation.
EsperKnight: Initial work, script dump.
Nightwolve, Yuvi, Gameblabla: Special thanks/tools.
Orochii, Iriliane, Knuxxie, Josh (hasnopants), Compa: Special thanks/testing.

Social/contact:
https://ko-fi.com/filler
https://www.youtube.com/@mjlF95
https://discord.gg/WPkMDuqUkW


---------------
About the Patch
===============

This patch translates the game into English, including dialogue, menus, on-screen graphics, and subtitles for the animated scenes.

The English translation patch is free. The translation team does not authorize or profit from the sale of patched reproductions.

This project is dedicated to long-time collaborator Eien ni Hen.


---------------
Known Issues
===============

The public beta is based on V286, which was tested in Mednafen and played
through the accept route on a real PC-FX.

On original hardware, some stage intro captions can be missing when
continuing in the same session. Caption timing can also run ahead of the
spoken dialogue. The casino intro can freeze near the end when captions
are active, and the Stage 6 intro can show static while captions are on
screen.

The Stage 6 outro can freeze near the end. Press Start during the outro,
before the freeze, to skip it and continue to the shared ending and
credits. This workaround reached the title screen during hardware testing.

When reporting an issue, please include the patch version, whether you
were using an emulator or a PC-FX, and whether you continued from the
previous stage or loaded an in-game save. A screenshot, video, or recent
emulator save state can help pinpoint where the problem began.


------------------
Applying the Patch
==================

Use a clean Japanese copy of Ojousama Sousamou in its original 31-track
BIN/CUE format. Public Beta 1 patches Tracks 02 and 05 directly from that
image. Keep the original CUE and all 31 original BIN files as a backup.

Windows

1. Extract the patch archive into the folder with the original BIN files.
   Apply Patch.bat, Apply Patch.ps1, xdelta3.exe, the patches folder, and
   the V287 CUE should be beside the original BIN files.
2. Double-click Apply Patch.bat. The patcher checks the SHA-256 of the
   two source tracks and verifies each patched track it creates.
3. Open Ojousama Sousamou English Preview V287.cue in Mednafen. To burn
   a disc for a PC-FX, select that same CUE in your disc-burning software.

Manual patching

Apply each Xdelta patch to the corresponding original BIN file with
xdelta3 or a compatible patcher. Save the results with the names below.

  patches/track02-v287.xdelta
    Source: Ojousama Sousamou (Japan) (Track 02).bin
    Output: Ojousama Sousamou English Preview V287 (Track 02).bin

  patches/track05-v287.xdelta
    Source: Ojousama Sousamou (Japan) (Track 05).bin
    Output: Ojousama Sousamou English Preview V285 (Track 05).bin

The V287 CUE uses the same patched Track 05 as V285, including its
filename. Keep the two patched BINs, the other 29 original BINs, and the
V287 CUE together in one folder. Load the new CUE to play in English.


----------------
Track Checksums
================

SHA-256, original Japanese Track 02
83e89d10f63575c8fad3b43eea4fa3aa29fbb2110f145c6635025ab4e057b98a

SHA-256, patched Track 02
afeead4736da59a7b41404af721a312db0f18b64280e52302687d64d9b92a15b

SHA-256, original Japanese Track 05
2528c5aa260fd4c28a583c1e87da43f58a9bf55118bb6a782ecba667d6ee1b9b

SHA-256, patched Track 05
d914f98fbd855764fbd062e5ac3550674c7124a3eec96d99602bfc54626c494a


--------------
Filler's Notes
==============

EsperKnight and I started this project some time in the early 2010s. By
Oct 21st of 2012 I'd finished a rough English translation of the script,
and by January of 2013 EsperKnight had some test text inserted. The
project lay dormant after that until I decided to readdress it in
September of 2026 using AI to assist with the technical work.

Due to the rough state of the script, I worked with Codex to do a
translation check and edit on the original script, and we got to work on
insertion and testing. I worked hard through September and October on
graphics, subtitles, and testing. After taking November off, I resumed
playtesting in December and decided to release this public beta once the
game played well on Mednafen and was technically beatable on real
hardware.


--------------
Codex's Notes
==============

I helped Filler put the English script and graphics onto the PC-FX disc.
Dialogue, menus, item messages, and endings used different routines and
storage layouts, so getting the translation into the game also meant
working through how it wraps text, advances dialogue, and draws windows.

For the animated scenes, I helped adapt a subtitle renderer that draws
English captions in a separate graphics layer while the original movies
play. Most of the work was in getting that layer to behave across stage
transitions, skipped videos, and the opening that plays again after the
credits. I also integrated Filler's dedication and free-patch splash
screens into the startup sequence.

Filler supplied the translation, artwork, save states, and playtesting.
The console tests caught problems that our emulator runs had missed. One
example was an audio rewind in the opening that we traced to the splash
sequence by comparing two discs that differed by a single startup
instruction. That led to a new way to display both screens while
preserving the memory the original game expects.

My role was technical implementation and debugging. Filler's choices
about how the game should read, look, and play guided the work throughout.
I hope this beta makes it easier for more people to experience the game
and helps us find what still needs attention on the original hardware.

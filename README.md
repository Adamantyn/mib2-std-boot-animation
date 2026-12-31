# MIB2 Standard extra start animations

Nine start animations in the newer VW look for the **MIB2 Standard** head unit (*TechniSat MST2*, PQ), added **beside**
the ones the unit already has. No factory file is overwritten.

- **GTI, GTD, R and Welcome are ported from MIB3**, the newer VW head unit, and rebuilt to run on the MIB2 Standard.
- **GTI | 50 is a custom one, made for this project.** It uses the MIB3 GTI scene with our own GTI | 50 badge. It is not a
  factory animation: we have not found it in any VW software, so you will not get it anywhere else.
- **Passat is a custom one too:** the MIB3 GTD scene with PASSAT lettering in place of GTD. Not a factory animation.
- **Audi is a custom one as well:** the red MIB3 GTI scene with the Audi rings in place of the VW sign and the red Audi
  lettering in place of GTI. Not a factory animation.
  **Only for people who fitted a VW Composition Media or Discover Media (MIB2 Standard, PQ) in their Audi**, for example
  an Audi A3 8P. It does not work on Audi's own factory units (MMI). See [Which units](#which-units) for the software.
- **CC is a custom one too:** the red MIB3 GTI scene with red CC lettering in place of GTI. Not a factory animation.
- **R36 is a custom one too:** the blue MIB3 R scene with white R36 lettering in place of the R. Not a factory animation.

> **You do this at your own risk.** The author is not responsible for any damage to your unit, your car or anything else.
> There is no warranty of any kind. If you are not sure what you are doing, do not install it.
>
> Not affiliated with Volkswagen AG, Audi AG, TechniSat, Fender or Dynaudio.

## Preview

<p align="center">
<img src="gif/all.gif" width="800" alt="All nine start animations one after another: GTI | 50, GTI, GTD, R, Welcome, Passat, Audi, CC, R36, with the Dynaudio, Fender or no sound logo at the end">
</p>

All nine play one after another, with the different endings. Every animation has all three endings: the unit itself picks
Dynaudio, Fender or none, from its own sound brand setting.

## The nine animations

| 5F coding byte 18 (hex) | Number | Animation |
|---|---|---|
| 32 | 50 | GTI \| 50 (red), custom |
| 33 | 51 | GTI (red), from MIB3 |
| 34 | 52 | GTD (white), from MIB3 |
| 35 | 53 | R, filled logo (blue), MIB3 scene |
| 36 | 54 | Welcome to Volkswagen (white), from MIB3 |
| 37 | 55 | Passat (white), custom |
| 38 | 56 | Audi (red), custom, for an Audi with a fitted VW unit |
| 39 | 57 | CC (red), custom |
| 3A | 58 | R36 (blue), custom |

Each one ends with the sound logo the unit is set to: Fender, Dynaudio, or none (then the badge stays). That setting is
not in the 5F long coding. It only changes the picture here, these files do not touch the sound.

## Which units

| Unit software | State |
|---|---|
| 0605 | **tested on a real unit** (US PQ 0605), numbers 50 to 54, with a sound brand set: the sound logo at the end shows clean |
| 0478 | **tested on a real unit** (US PQ 0478), numbers 50 to 54, with no sound brand set: the badge stays |
| 0480, 0604 | same factory animations and picture format, never tried |
| 0367 | same picture format, never tried |
| 0138, 0253, 0516, radio without navigation or app screen (stdRadio) | not supported, the script refuses |

Numbers 55 (Passat), 56 (Audi), 57 (CC) and 58 (R36) are new and have run in the emulator only so far, not on a real unit.
Number 53 (R) now has the filled logo; the real-unit tests were done with the earlier outline logo, the filled one has run
in the emulator only. A unit that has the earlier R gets the new one when you run add again.

The script recognises the software by the sizes of the unit's own animation files and changes nothing on any other.

## Install

You need the MIB STD2 Toolbox on the unit and a FAT32 SD card.

1. Copy the `bootanim` folder to the root of the card, and `toolbox_bootanim_add.sh` to the root as `toolbox.sh`.
2. On the unit: `Tools -> Run toolbox.sh`. It ends with FINISHED. The start screen does not change yet.
3. With your diagnostic tool: address 5F, long coding. **Write down byte 18 (counted from 0)**, then set it to a value
   from the table. A tool that asks for a workshop code needs one before it writes.
4. Restart. If the old animation still shows, leave the unit on for 5 minutes: it stores the new one by itself.
   **Do not cut the power in that time.** Then restart again.
   (On the real 0478 unit each new animation was seen within about 1 to 2 minutes after the coding change.)

To change to another one, repeat steps 3 and 4. The card is not needed for that.

## Undo

1. Set byte 18 back to its old value, restart, leave the unit on for 5 minutes, restart. The factory animation is back.
2. Then run `toolbox_bootanim_remove.sh` as `toolbox.sh`. It takes the nine files away.

Do step 1 first. If the file is missing while its number is still coded, the unit keeps showing the last stored animation.

## Folder

- `toolbox_bootanim_add.sh`, `toolbox_bootanim_remove.sh`: the two card entries
- `bootanim/`: the script and the nine animations; a record of every run is written here (`recordN.txt`)
- `gif/`: the preview above, made from the `.boot` files

## License

MIT, see [LICENSE](LICENSE). It covers this project's own scripts (`bootanim/bootanim.sh`, `toolbox_*.sh`) and this text.

It does not cover the pictures and logos in the `.boot` files and the preview. They belong to their owners (Volkswagen, Audi,
Fender, Dynaudio) and come from VW group software.

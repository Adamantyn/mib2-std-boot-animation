# MIB2 Standard extra start animations

Five start animations in the newer VW look for the **MIB2 Standard** head unit (*TechniSat MST2*, PQ), added **beside**
the ones the unit already has. No factory file is overwritten.

## Choose one to watch

Click a name, then the sound logo. The picture opens right here and the one before closes.

<table>
<tr>
<td valign="top" nowrap>
<details name="animation" open>
<summary><kbd>&nbsp;<b>GTI&nbsp;|&nbsp;50</b>&nbsp;</kbd></summary>
<p>5F coding byte 18 = <b>32</b> (hex)<br>Sound logo:</p>
<details name="sound-gti50" open>
<summary><kbd>&nbsp;Dynaudio&nbsp;</kbd></summary>
<br>
<img src="gif/gti50_dynaudio.gif" width="390" alt="GTI | 50 start animation, sound logo: Dynaudio">
</details>
<details name="sound-gti50">
<summary><kbd>&nbsp;Fender&nbsp;</kbd></summary>
<br>
<img src="gif/gti50_fender.gif" width="390" alt="GTI | 50 start animation, sound logo: Fender">
</details>
<details name="sound-gti50">
<summary><kbd>&nbsp;None&nbsp;</kbd></summary>
<br>
<img src="gif/gti50_none.gif" width="390" alt="GTI | 50 start animation, sound logo: None">
</details>
</details>
</td>
<td valign="top" nowrap>
<details name="animation">
<summary><kbd>&nbsp;<b>GTI</b>&nbsp;</kbd></summary>
<p>5F coding byte 18 = <b>33</b> (hex)<br>Sound logo:</p>
<details name="sound-gti" open>
<summary><kbd>&nbsp;Dynaudio&nbsp;</kbd></summary>
<br>
<img src="gif/gti_dynaudio.gif" width="390" alt="GTI start animation, sound logo: Dynaudio">
</details>
<details name="sound-gti">
<summary><kbd>&nbsp;Fender&nbsp;</kbd></summary>
<br>
<img src="gif/gti_fender.gif" width="390" alt="GTI start animation, sound logo: Fender">
</details>
<details name="sound-gti">
<summary><kbd>&nbsp;None&nbsp;</kbd></summary>
<br>
<img src="gif/gti_none.gif" width="390" alt="GTI start animation, sound logo: None">
</details>
</details>
</td>
<td valign="top" nowrap>
<details name="animation">
<summary><kbd>&nbsp;<b>GTD</b>&nbsp;</kbd></summary>
<p>5F coding byte 18 = <b>34</b> (hex)<br>Sound logo:</p>
<details name="sound-gtd" open>
<summary><kbd>&nbsp;Dynaudio&nbsp;</kbd></summary>
<br>
<img src="gif/gtd_dynaudio.gif" width="390" alt="GTD start animation, sound logo: Dynaudio">
</details>
<details name="sound-gtd">
<summary><kbd>&nbsp;Fender&nbsp;</kbd></summary>
<br>
<img src="gif/gtd_fender.gif" width="390" alt="GTD start animation, sound logo: Fender">
</details>
<details name="sound-gtd">
<summary><kbd>&nbsp;None&nbsp;</kbd></summary>
<br>
<img src="gif/gtd_none.gif" width="390" alt="GTD start animation, sound logo: None">
</details>
</details>
</td>
<td valign="top" nowrap>
<details name="animation">
<summary><kbd>&nbsp;<b>R</b>&nbsp;</kbd></summary>
<p>5F coding byte 18 = <b>35</b> (hex)<br>Sound logo:</p>
<details name="sound-r" open>
<summary><kbd>&nbsp;Dynaudio&nbsp;</kbd></summary>
<br>
<img src="gif/r_dynaudio.gif" width="390" alt="R start animation, sound logo: Dynaudio">
</details>
<details name="sound-r">
<summary><kbd>&nbsp;Fender&nbsp;</kbd></summary>
<br>
<img src="gif/r_fender.gif" width="390" alt="R start animation, sound logo: Fender">
</details>
<details name="sound-r">
<summary><kbd>&nbsp;None&nbsp;</kbd></summary>
<br>
<img src="gif/r_none.gif" width="390" alt="R start animation, sound logo: None">
</details>
</details>
</td>
<td valign="top" nowrap>
<details name="animation">
<summary><kbd>&nbsp;<b>Welcome</b>&nbsp;</kbd></summary>
<p>5F coding byte 18 = <b>36</b> (hex)<br>Sound logo:</p>
<details name="sound-welcome" open>
<summary><kbd>&nbsp;Dynaudio&nbsp;</kbd></summary>
<br>
<img src="gif/welcome_dynaudio.gif" width="390" alt="Welcome start animation, sound logo: Dynaudio">
</details>
<details name="sound-welcome">
<summary><kbd>&nbsp;Fender&nbsp;</kbd></summary>
<br>
<img src="gif/welcome_fender.gif" width="390" alt="Welcome start animation, sound logo: Fender">
</details>
<details name="sound-welcome">
<summary><kbd>&nbsp;None&nbsp;</kbd></summary>
<br>
<img src="gif/welcome_none.gif" width="390" alt="Welcome start animation, sound logo: None">
</details>
</details>
</td>
</tr>
</table>

The sound logo is picked by the unit itself, from its own sound brand setting. The choice here only changes the preview.

## The five animations

| 5F coding byte 18 (hex) | Number | Animation |
|---|---|---|
| 32 | 50 | GTI \| 50 (red) |
| 33 | 51 | GTI (red) |
| 34 | 52 | GTD (white) |
| 35 | 53 | R, outline logo (blue) |
| 36 | 54 | Welcome to Volkswagen (white) |

Each one ends with the sound logo the unit is set to: Fender, Dynaudio, or none (then the badge stays). That setting is
not in the 5F long coding. It only changes the picture here, these files do not touch the sound.

**Not affiliated with Volkswagen AG, TechniSat, Fender or Dynaudio. You do this at your own risk.**

## Which units

| Unit software | State |
|---|---|
| 0478 | all five ran on a real unit (US PQ 0478) that shows no sound logo. The Fender and Dynaudio endings of these files have only run in an emulator |
| 0605 | emulator only |
| 0480, 0604 | same factory animations and picture format, never tried |
| 0367 | same picture format, never tried |
| 0138, 0253, 0516, radio without navigation or app screen (stdRadio) | not supported, the script refuses |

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
2. Then run `toolbox_bootanim_remove.sh` as `toolbox.sh`. It takes the five files away.

Do step 1 first. If the file is missing while its number is still coded, the unit keeps showing the last stored animation.

## Folder

- `toolbox_bootanim_add.sh`, `toolbox_bootanim_remove.sh`: the two card entries
- `bootanim/`: the script and the five animations; a record of every run is written here (`recordN.txt`)
- `gif/`: the previews above, made from the `.boot` files
- `src/`: the programs that built the animations from the start pictures

The pictures and logos belong to their owners (Volkswagen, Fender, Dynaudio). They come from VW group software and are
not covered by any licence of this project.

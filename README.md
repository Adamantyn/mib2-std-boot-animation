# MIB2 Standard extra start animations

Five start animations in the newer VW look for the **MIB2 Standard** head unit (*TechniSat MST2*, PQ), added **beside**
the ones the unit already has. No factory file is overwritten.

## Choose one to watch

<a name="show-gti50-dynaudio"></a>

<p align="center">
<kbd>&nbsp;&#9654;&nbsp;<b>GTI | 50</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Dynaudio</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti50-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti50-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gti50_dynaudio.gif" width="640" alt="GTI | 50 start animation, sound logo: Dynaudio">
</p>
<p align="center">5F coding byte 18 = <b>32</b> (hex)</p>

The sound logo is picked by the unit itself, from its own sound brand setting. The boxes here only change the preview.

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

## All previews

The buttons above lead here. [Back to the top](#choose-one-to-watch)

<a name="show-gti50-fender"></a>

<p align="center">
<kbd>&nbsp;&#9654;&nbsp;<b>GTI | 50</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gti50-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Fender</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti50-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gti50_fender.gif" width="640" alt="GTI | 50 start animation, sound logo: Fender">
</p>
<p align="center">5F coding byte 18 = <b>32</b> (hex)</p>

---

<a name="show-gti50-none"></a>

<p align="center">
<kbd>&nbsp;&#9654;&nbsp;<b>GTI | 50</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gti50-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti50-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>None</b>&nbsp;</kbd>
</p>
<p align="center">
<img src="gif/gti50_none.gif" width="640" alt="GTI | 50 start animation, sound logo: None">
</p>
<p align="center">5F coding byte 18 = <b>32</b> (hex)</p>

---

<a name="show-gti-dynaudio"></a>

<p align="center">
<a href="#show-gti50-dynaudio"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTI</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Dynaudio</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gti_dynaudio.gif" width="640" alt="GTI start animation, sound logo: Dynaudio">
</p>
<p align="center">5F coding byte 18 = <b>33</b> (hex)</p>

---

<a name="show-gti-fender"></a>

<p align="center">
<a href="#show-gti50-fender"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTI</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Fender</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gti_fender.gif" width="640" alt="GTI start animation, sound logo: Fender">
</p>
<p align="center">5F coding byte 18 = <b>33</b> (hex)</p>

---

<a name="show-gti-none"></a>

<p align="center">
<a href="#show-gti50-none"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTI</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>None</b>&nbsp;</kbd>
</p>
<p align="center">
<img src="gif/gti_none.gif" width="640" alt="GTI start animation, sound logo: None">
</p>
<p align="center">5F coding byte 18 = <b>33</b> (hex)</p>

---

<a name="show-gtd-dynaudio"></a>

<p align="center">
<a href="#show-gti50-dynaudio"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTD</b>&nbsp;</kbd>
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Dynaudio</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gtd_dynaudio.gif" width="640" alt="GTD start animation, sound logo: Dynaudio">
</p>
<p align="center">5F coding byte 18 = <b>34</b> (hex)</p>

---

<a name="show-gtd-fender"></a>

<p align="center">
<a href="#show-gti50-fender"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTD</b>&nbsp;</kbd>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Fender</b>&nbsp;</kbd>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/gtd_fender.gif" width="640" alt="GTD start animation, sound logo: Fender">
</p>
<p align="center">5F coding byte 18 = <b>34</b> (hex)</p>

---

<a name="show-gtd-none"></a>

<p align="center">
<a href="#show-gti50-none"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>GTD</b>&nbsp;</kbd>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>None</b>&nbsp;</kbd>
</p>
<p align="center">
<img src="gif/gtd_none.gif" width="640" alt="GTD start animation, sound logo: None">
</p>
<p align="center">5F coding byte 18 = <b>34</b> (hex)</p>

---

<a name="show-r-dynaudio"></a>

<p align="center">
<a href="#show-gti50-dynaudio"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>R</b>&nbsp;</kbd>
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Dynaudio</b>&nbsp;</kbd>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/r_dynaudio.gif" width="640" alt="R start animation, sound logo: Dynaudio">
</p>
<p align="center">5F coding byte 18 = <b>35</b> (hex)</p>

---

<a name="show-r-fender"></a>

<p align="center">
<a href="#show-gti50-fender"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>R</b>&nbsp;</kbd>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Fender</b>&nbsp;</kbd>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/r_fender.gif" width="640" alt="R start animation, sound logo: Fender">
</p>
<p align="center">5F coding byte 18 = <b>35</b> (hex)</p>

---

<a name="show-r-none"></a>

<p align="center">
<a href="#show-gti50-none"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>R</b>&nbsp;</kbd>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;Welcome&nbsp;</kbd></a>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>None</b>&nbsp;</kbd>
</p>
<p align="center">
<img src="gif/r_none.gif" width="640" alt="R start animation, sound logo: None">
</p>
<p align="center">5F coding byte 18 = <b>35</b> (hex)</p>

---

<a name="show-welcome-dynaudio"></a>

<p align="center">
<a href="#show-gti50-dynaudio"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-dynaudio"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-dynaudio"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-dynaudio"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>Welcome</b>&nbsp;</kbd>
</p>
<p align="center">
Sound logo:
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Dynaudio</b>&nbsp;</kbd>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/welcome_dynaudio.gif" width="640" alt="Welcome start animation, sound logo: Dynaudio">
</p>
<p align="center">5F coding byte 18 = <b>36</b> (hex)</p>

---

<a name="show-welcome-fender"></a>

<p align="center">
<a href="#show-gti50-fender"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-fender"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-fender"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-fender"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>Welcome</b>&nbsp;</kbd>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>Fender</b>&nbsp;</kbd>
&nbsp;
<a href="#show-welcome-none"><kbd>&nbsp;&#9744;&nbsp;None&nbsp;</kbd></a>
</p>
<p align="center">
<img src="gif/welcome_fender.gif" width="640" alt="Welcome start animation, sound logo: Fender">
</p>
<p align="center">5F coding byte 18 = <b>36</b> (hex)</p>

---

<a name="show-welcome-none"></a>

<p align="center">
<a href="#show-gti50-none"><kbd>&nbsp;GTI | 50&nbsp;</kbd></a>
&nbsp;
<a href="#show-gti-none"><kbd>&nbsp;GTI&nbsp;</kbd></a>
&nbsp;
<a href="#show-gtd-none"><kbd>&nbsp;GTD&nbsp;</kbd></a>
&nbsp;
<a href="#show-r-none"><kbd>&nbsp;R&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9654;&nbsp;<b>Welcome</b>&nbsp;</kbd>
</p>
<p align="center">
Sound logo:
&nbsp;
<a href="#show-welcome-dynaudio"><kbd>&nbsp;&#9744;&nbsp;Dynaudio&nbsp;</kbd></a>
&nbsp;
<a href="#show-welcome-fender"><kbd>&nbsp;&#9744;&nbsp;Fender&nbsp;</kbd></a>
&nbsp;
<kbd>&nbsp;&#9745;&nbsp;<b>None</b>&nbsp;</kbd>
</p>
<p align="center">
<img src="gif/welcome_none.gif" width="640" alt="Welcome start animation, sound logo: None">
</p>
<p align="center">5F coding byte 18 = <b>36</b> (hex)</p>

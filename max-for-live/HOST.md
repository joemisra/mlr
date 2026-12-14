# ṛta Host for Ableton Live

For templates, build the whole folder inside your Live User Library under
`Presets/Instruments/Max Instrument/RTA Host` and load the instrument there.
Live can copy just the .amxd into Imported when saving a template from an
external folder. The engine, HUD, clock and drum lab need their sibling files.

Live Stop cancels queued launches and stops players and patterns. The built-in
channel strips feed the group outputs directly. Use Live tracks for plug-ins.
Open sessions with populated plug-in racks in standalone ṛta.

Keep the generated folder together. Drop RTA Host Instrument.amxd into the instrument slot of an empty MIDI track.
Use one instance per Live process because ṛta uses shared named buses. Save
your work and close standalone ṛta before using the same hardware grid.
The Max environment used by Live needs RNBO, Node for Max and ṛta's usual
serialosc externals.

Click **Open ṛta** for the HUD. Map or automate **Master** in the device strip. Use the instrument controls
button there for the RNBO lab. Start Live's transport to supply the beat
phase, then use ṛta's normal launch controls. The strip shows the BPM received by the sample players. Pulse flashes when their quantized launch clock fires. Select a file and track in Samples, click Assign, then trigger a slice on the grid.
The instrument returns ṛta’s stereo master to the MIDI track. Use the grid and HUD for launches. Live audio tracks can receive and record the stereo output pairs listed below.

## Live clips

Select an audio clip in Live’s Clip View and finish recording. In the HUD,
open Samples, select a destination track and click **Grab Clip** for the
start/end markers or **Grab Loop** for the enabled loop brace. The track
gets the new sample without launching it. Other tracks keep their buffers.

The host uses FFmpeg (Homebrew on macOS) to copy the source region to
`~/Music/RTA/Live` as stereo 32-bit float WAV. Warp markers locate the
source boundaries. To capture time stretching, fades, pitch or effects,
resample in Live first. Keep those WAVs with your backups.

## Saving and installing

Save the .mlr-session folder from the HUD, then save the Live Set.
Live remembers the absolute path and opens the latest saved version stopped.
Musical edits require a HUD save. Sets linked to the same folder share edits.
Use Save As for independent versions. If you move the folder, open it in
the HUD and save the Set again. New clears the link.

With the device unloaded, run `node scripts/install_rta_host.js` from the
checkout to rebuild and verify the complete instrument in the default macOS
User Library. The previous installation stays under `~/Music/RTA/Host Backups`.
Existing template files stay in place. Use the template pointing to the full
User Library installation. An isolated Imported .amxd lacks the runtime.

Build a fresh folder with `node scripts/build_rta_host.js OUTPUT_DIRECTORY`.

## Live template outputs

All pairs are stereo and active on load. Choose **Local RNBO** in the instrument
lab for internal voice audio. The master includes group audio, sample previews
and the eight voices. Group stems follow group processing, volume and mute.
Voice stems follow the voice level. All stems are independent of the Master dial.

| Group | Output | Voice | Output |
|---|---|---|---|
| 1 | 3/4 | Kick | 19/20 |
| 2 | 5/6 | Snare | 21/22 |
| 3 | 7/8 | Hat | 23/24 |
| 4 | 9/10 | Clap | 25/26 |
| 5 | 11/12 | Tom | 27/28 |
| 6 | 13/14 | Rim | 29/30 |
| 7 | 15/16 | Bell | 31/32 |
| 8 | 17/18 | FM Bass | 33/34 |

For each receiving audio track, choose the host track in **Audio From**,
select its device output pair and set **Monitor** to **In**. When mixing all
sixteen stems, route the host track to **Sends Only** with its sends down
to avoid doubling the mix. Browser previews are on the main pair only.

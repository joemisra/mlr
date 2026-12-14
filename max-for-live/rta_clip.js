"use strict";

// Called on a HUD gesture so the Live API reads one clip ID for the whole operation.
function selectedRegion(mode) {
    var clip = new LiveAPI(null, "live_set view detail_clip");
    if (!Number(clip.id) || !Number(clip.get("is_audio_clip"))) {
        throw Error("Select an audio clip in Live’s Clip View");
    }
    if (Number(clip.get("is_recording"))) throw Error("Finish recording the clip first");
    var file = String(clip.get("file_path"));
    if (!file) throw Error("Clip audio is unavailable");
    var loop = mode === "loop";
    if (loop && !Number(clip.get("looping"))) throw Error("Enable Loop in Live first");
    var start = Number(clip.get(loop ? "loop_start" : "start_marker"));
    var end = Number(clip.get(loop ? "loop_end" : "end_marker"));
    if (Number(clip.get("warping"))) {
        var result = clip.get("warp_markers");
        var data = result;
        if (Array.isArray(result) && typeof result[0] !== "object") {
            data = result[result.length - 1];
        }
        if (typeof data === "string") {
            data = JSON.parse(data.charAt(0) === "{" ? data : new Dict(data).stringify());
        }
        var markers = data.warp_markers || data;
        start = seconds(markers, start);
        end = seconds(markers, end);
    }
    if (!isFinite(start) || !isFinite(end) || end <= Math.max(0, start)) {
        throw Error("Check the clip boundaries in Live");
    }
    return {file:file, start:Math.max(0,start), end:end, mode:mode};
}

function seconds(markers, beat) {
    if (!Array.isArray(markers) || markers.length < 2) throw Error("Consolidate this warped clip in Live first");
    var index = 1;
    while (index < markers.length - 1 && markers[index].beat_time < beat) index++;
    var a = markers[index - 1], b = markers[index];
    var fraction = (beat - a.beat_time) / (b.beat_time - a.beat_time);
    return Number(a.sample_time) + fraction * (b.sample_time - a.sample_time);
}

module.exports = {selectedRegion:selectedRegion, seconds:seconds};

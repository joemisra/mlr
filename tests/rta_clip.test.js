const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const vm=require('node:vm');
const os=require('node:os');
const {execFileSync}=require('node:child_process');
const {extract}=require('../max-for-live/rta_extract');

test('Live clip and loop use different markers and interpolate warped beats',()=>{
 const props={is_audio_clip:1,is_recording:0,file_path:'/tmp/audio file.wav',looping:1,
  start_marker:0,end_marker:6,loop_start:2,loop_end:4,warping:0};
 const context={module:{},LiveAPI:function(){this.id=1;this.get=k=>[props[k]];}};
 vm.runInNewContext(fs.readFileSync(require.resolve('../max-for-live/rta_clip'),'utf8'),context);
 const {selectedRegion}=context.module.exports;
 assert.equal(selectedRegion('clip').end,6);
 props.warping=1;
 props.warp_markers=JSON.stringify({warp_markers:[{beat_time:0,sample_time:0},
  {beat_time:2,sample_time:1},{beat_time:6,sample_time:5}]});
 assert.equal(selectedRegion('loop').start,1);
 assert.equal(selectedRegion('loop').end,3);
 props.looping=0;
 assert.throws(()=>selectedRegion('loop'),/Enable Loop/);
 props.is_recording=1;
 assert.throws(()=>selectedRegion('clip'),/recording/);
});

test('Live extraction caches the selected stereo PCM frames',async t=>{
 const ffmpeg=['/opt/homebrew/bin/ffmpeg','/usr/local/bin/ffmpeg','/usr/bin/ffmpeg'].find(f=>fs.existsSync(f));
 if(!ffmpeg)return t.skip('FFmpeg unavailable');
 const folder=fs.mkdtempSync(path.join(os.tmpdir(),'rta-region-'));
 t.after(()=>fs.rmSync(folder,{recursive:true,force:true}));
 const file=path.join(folder,'source audio.wav');
 execFileSync(ffmpeg,['-v','error','-f','lavfi','-i','sine=duration=1:sample_rate=48000',file]);
 const region={file,start:0.25,end:0.75};
 const output=await extract(region,folder);
 assert.equal(await extract(region,folder),output);
 const wav=fs.readFileSync(output);
 assert.equal(wav.readUInt32LE(wav.indexOf('data')+4),24000*2*4);
});

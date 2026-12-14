// Build an unfrozen Max Instrument with its runtime beside the device.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const {createHash} = require('node:crypto');
const {execFileSync} = require('node:child_process');

function digest(file) {
 return createHash('sha256').update(fs.readFileSync(file)).digest('hex');
}
const {build, rtaEntry, visit, removeBoxes, object, connect} = require('./build_editions');

const instrumentType = Buffer.from('iiii').readUInt32LE(0);
const voices = ['kick','snare','hat','clap','tom','rim','bell','bass'];
const sides = ['left','right'];

function adapt(p, file) {
 // Live owns the audio interface and its transport for this build.
 removeBoxes(p, b => /^(?:ezdac~|dac~|adstatus switch|link\.session|mlr_cv_outputs)(?: |$)/.test(b.text || b.maxclass));
 if (file==='grid_router_io.maxpat') {
  removeBoxes(p,b=>b.maxclass==='message' && /;\s*dsp takeover 1/.test(b.text));
 }
 if (file==='rta_engine.maxpat') {
  removeBoxes(p,b=>/^tabcontroller\b|^;\s*dsp driver setup$/.test(b.text || ''));
 }
 if (file==='hud.maxpat') {
  removeBoxes(p,b=>['mlr_plugin_service','mlr_plugin_transport'].includes(b.text));
 }
 if (file==='pl.maxpat' && p.boxes.some(({box})=>box.id==='obj-plugin-rack')) {
  for (const {patchline} of p.lines) {
   if (patchline.source[0]==='obj-plugin-rack') patchline.source[0]='obj-channel-strip';
  }
  removeBoxes(p,b=>b.id==='obj-plugin-rack');
  // Disarm a quantized cut that hasn't reached its first pulse yet.
  connect(p,'obj-6',0,'obj-70',0);
 }
 for (const key of Object.keys(p.parameters || {})) {
  if (key.includes('obj-plugin-rack')) delete p.parameters[key];
 }
 // Session recall may publish standalone BPM. Hosted readers follow Live.
 for (const {box} of p.boxes) {
  if (box.text==='r [time]bpm') box.text='r rta_live_tempo';
 }
 const input = p.boxes.find(({box}) => /^adc~ /.test(box.text || ''));
 if (input) {
  for (const [index,side] of ['L','R'].entries()) {
   const id='live-input-'+side;
   p.boxes.push(object(id,'receive~ rta_live_input_'+side,20+index*200,560));
   for (const {patchline} of p.lines) {
    if (patchline.source[0]===input.box.id && patchline.source[1]===index) patchline.source=[id,0];
   }
  }
  removeBoxes(p,b=>b===input.box);
 }
 if (file==='time.maxpat' && p.boxes.some(({box})=>box.text==='sync~')) {
  // Preserve the original phase dividers and both-edge pulse routing.
  for (const {patchline} of p.lines) {
   if (patchline.source[0]==='obj-95' && patchline.source[1]===0) patchline.source=['live-phase',0];
  }
  removeBoxes(p,b=>['obj-95','obj-74','obj-33'].includes(b.id));
  p.boxes.push(object('live-phase','plugphasor~'),object('live-tempo','r rta_live_tempo',220));
  connect(p,'live-tempo',0,'obj-79',0);
 }
}

function device() {
 const panel=rtaEntry().patcher;
 removeBoxes(panel,b=>['audio','audio-send','audio-default','audio-label','clock','master','master-label','master-send','master-default'].includes(b.id));
 // pcontrol needs a real inlet on each window it opens.
 panel.boxes.push({box:{id:'window-inlet',maxclass:'inlet',patching_rect:[20,880,30,30]}});
 // Resolve the edition's adapted clock by filename, as the standalone entry does.
 panel.boxes.push({box:{id:'clock',maxclass:'bpatcher',name:'time.maxpat',
  numinlets:0,numoutlets:0,patching_rect:[440,840,282,64]}});
 panel.boxes.find(({box})=>box.id==='teardown').box.text='; gridrouter sessionStopAndReset; sample_bank previewStop';
 const p={fileversion:1,rect:[60,60,800,550],openinpresentation:1,devicewidth:160,boxes:[],lines:[]};
 const add=(id,text,x,y)=>p.boxes.push(object(id,text,x,y));
 p.boxes.push({box:{id:'open',maxclass:'textbutton',text:'Open ṛta',patching_rect:[10,10,140,38],presentation:1,presentation_rect:[10,12,140,38]}});
 add('open-message','open',10,65);
 p.boxes.at(-1).box.maxclass='message';
 add('window','pcontrol',10,100);
 add('panel','p RTA',10,135);
 p.boxes.at(-1).box.patcher=panel;
 connect(p,'open',0,'open-message',0);connect(p,'open-message',0,'window',0);connect(p,'window',0,'panel',0);
 p.boxes.push({box:{id:'master',maxclass:'live.dial',parameter_enable:1,varname:'rta_master',
  patching_rect:[15,165,56,50],presentation:1,presentation_rect:[50,62,60,50],
  saved_attribute_attributes:{valueof:{parameter_longname:'RTA Master',parameter_shortname:'Master',
   parameter_type:1,parameter_mmin:0,parameter_mmax:158,parameter_initial_enable:1,parameter_initial:[120]}}}});
 add('master-send','s rta_master_level',94,165);
 connect(p,'master',0,'master-send',0);
 p.parameters={master:['RTA Master','Master',0]};
 add('input','plugin~',220,10);add('output','plugout~ @chans 34',220,1090);
 for (const [index,side] of ['L','R'].entries()) {
  add('in'+side,'send~ rta_live_input_'+side,220+200*index,55);
  add('out'+side,'receive~ out'+(index+1),220+200*index,125);
  connect(p,'input',index,'in'+side,0);connect(p,'out'+side,0,'output',index);
 }
 // 1–2 carry the master. The next sixteen stereo pairs are independent stems.
 for (const [channel,side] of sides.entries()) {
  const voiceMix='voice-mix-'+side;
  add(voiceMix,'send~ dac'+(channel+1),660+200*channel,1030);
  for (const [index,voice] of voices.entries()) {
   const group=index+1;
   const groupTap='group-'+group+'-'+side;
   const voiceTap=voice+'-'+side;
   add(groupTap,'receive~ '+group+'[rta_live_group]'+side,20+250*channel,560+index*48);
   add(voiceTap,'receive~ rnbo_'+voice+'_'+side,560+250*channel,560+index*48);
   connect(p,groupTap,0,'output',2+2*index+channel);
   connect(p,voiceTap,0,'output',18+2*index+channel);
   connect(p,voiceTap,0,voiceMix,0);
  }
 }
 add('ready','live.thisdevice',10,230);add('song','live.path live_set',10,270);
 add('tempo','live.observer tempo',10,310);add('publish','s rta_live_tempo',10,355);
 connect(p,'ready',0,'song',0);connect(p,'song',0,'tempo',1);connect(p,'tempo',0,'publish',0);
 // The observer also reports the initial state when a Set is opened.
 add('playing','live.observer is_playing',240,270);
 add('transition','change 0',240,310);
 add('stopped','sel 0',240,350);
 add('stop-all','; gridrouter liveTransportStop; sample_bank previewStop',450,350);
 p.boxes.at(-1).box.maxclass='message';
 connect(p,'song',0,'playing',1);
 connect(p,'playing',0,'transition',0);
 connect(p,'transition',0,'stopped',0);
 connect(p,'stopped',0,'stop-all',0);
 // Store only the saved bundle reference. A bang after device recall reads it once.
 add('session-write','r rta_live_link',700,220);
 add('session-link','pattr rta_session @thru 0',700,270);
 const link=p.boxes.at(-1).box;
 link.varname='rta_session';
 link.saved_object_attributes={parameter_enable:1};
 link.restore=["none"];
 link.saved_attribute_attributes={valueof:{parameter_longname:'RTA Session',parameter_shortname:'Session',
  parameter_type:3,parameter_invisible:1}};
 p.parameters['session-link']=['RTA Session','Session',0];
 add('read-link','deferlow',700,180);
 add('restore-link','prepend live_recall',700,310);
 add('session-command','s mlr_session_cmd',700,360);
 connect(p,'ready',0,'read-link',0);
 connect(p,'read-link',0,'session-link',0);
 connect(p,'session-write',0,'session-link',0);
 connect(p,'session-link',0,'restore-link',0);
 connect(p,'restore-link',0,'session-command',0);
 // Monitor the same buses consumed by ch's speed calculation and pl's launch gate.
 add('tempo-read','r rta_live_tempo',220,405);
 add('pulse-read','r [mlr]trig',440,405);
 p.boxes.push({box:{id:'bpm-display',maxclass:'flonum',ignoreclick:1,
  patching_rect:[220,448,54,20],presentation:1,presentation_rect:[37,126,54,20]}});
 p.boxes.push({box:{id:'pulse-display',maxclass:'button',ignoreclick:1,
  patching_rect:[440,448,15,15],presentation:1,presentation_rect:[138,128,15,15]}});
 for (const [id,text,x] of [['tempo-label','BPM',3],['pulse-label','Pulse',96]]) {
  p.boxes.push({box:{id,maxclass:'comment',text,patching_rect:[x,490,40,20],
   presentation:1,presentation_rect:[x,126,40,20]}});
 }
 connect(p,'tempo-read',0,'bpm-display',0);
 connect(p,'pulse-read',0,'pulse-display',0);
 // The Max for Live project dictionary belongs inside the device patcher.
 p.project={name:'RTA Host Instrument',version:1,amxdtype:instrumentType,devpath:'.',devpathtype:0,
  hideprojectwindow:1,autoorganize:0,autolocalize:0,contents:{patchers:{}},searchpath:{}};
 return {patcher:p};
}

function buildHost(destination) {
 build('rta',destination);
 for (const moduleName of ['rta_clip.js','rta_extract.js']) {
  fs.copyFileSync(path.join(__dirname,'../max-for-live',moduleName),path.join(destination,moduleName));
 }
 const identityFile=path.join(destination,'mlr_product.js');
 const identity={...require(path.resolve(identityFile)),liveHost:true};
 fs.writeFileSync(identityFile,'"use strict";\nmodule.exports = Object.freeze('+JSON.stringify(identity)+');\n');
 for (const name of fs.readdirSync(destination).filter(n=>n.endsWith('.maxpat'))) {
  const file=path.join(destination,name);
  if (name.startsWith('mlr_plugin_')) {
   fs.unlinkSync(file);
   continue;
  }
  const doc=JSON.parse(fs.readFileSync(file));
  visit(doc.patcher,p=>adapt(p,name));
  if (name==='output.maxpat') {
   // pl outlets 1 and 2 carry post-strip, post-fader and post-mute audio.
   for (const [channel,side] of sides.entries()) {
    const tap='live-stem-'+side;
    doc.patcher.boxes.push(object(tap,'send~ #1[rta_live_group]'+side,20+220*channel,800));
    connect(doc.patcher,'obj-24',1+channel,tap,0);
   }
  }
  if (voices.some(voice=>name==='rnbo_'+voice+'.maxpat')) {
   for (const {box} of doc.patcher.boxes) {
    if (box.id==='audio-label' || box.id==='obj-outputnote') box.text='Audio goes to the Live master and this voice’s stereo output.';
   }
  }
  if (name==='rnbo_drum_lab.maxpat') {
   removeBoxes(doc.patcher,b=>['outputs','output-mode','output-level','output-level-label','output-default','level-default'].includes(b.id));
   const map=doc.patcher.boxes.find(({box})=>box.id==='output-map').box;
   map.text='Live outputs 19–34 · Kick / Snare / Hat / Clap / Tom / Rim / Bell / FM Bass · Stereo master 1–2';
   doc.patcher.boxes.push({box:{id:'window-inlet',maxclass:'inlet',patching_rect:[20,890,30,30]}});
  }
  fs.writeFileSync(file,JSON.stringify(doc,null,2)+'\n');
 }
 // Drop standalone launchers and their standalone build inventory.
 for (const file of ['_rta.maxpat','rta.maxproj','RTA Live Bridge.amxd','BUILD.json','START-HERE.md']) fs.unlinkSync(path.join(destination,file));
 const body=Buffer.from(JSON.stringify(device())+'\n\0');
 const header=Buffer.from('616d706604000000000000006d65746104000000000000007074636800000000','hex');
 header.writeUInt32LE(instrumentType,8);
 header.writeUInt32LE(body.length,28);
 fs.writeFileSync(path.join(destination,'RTA Host Instrument.amxd'),Buffer.concat([header,body]));
 fs.copyFileSync(path.join(__dirname,'../max-for-live/HOST.md'),path.join(destination,'START-HERE.md'));
 const files={};
 for(const name of fs.readdirSync(destination).sort()) files[name]=digest(path.join(destination,name));
 let revision='unknown';
 try {
  revision=execFileSync('git',['describe','--always','--dirty'],{cwd:__dirname,encoding:'utf8',stdio:['ignore','pipe','ignore']}).trim();
 } catch {} // Building from a source archive.
 fs.writeFileSync(path.join(destination,'HOST-BUILD.json'),JSON.stringify({revision,files},null,2)+'\n');
}

module.exports={buildHost,digest};

if(require.main===module) buildHost(path.resolve(process.argv[2]));

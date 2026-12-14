'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const {execFileSync} = require('node:child_process');

test('Live host embeds a named Max Instrument project and both window controls have target inlets', t => {
 const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'rta-host-'));
 t.after(() => fs.rmSync(tmp, {recursive:true, force:true}));
 const dest = path.join(tmp, 'host');
 execFileSync(process.execPath, [require.resolve('../scripts/build_rta_host'), dest]);
 const bytes = fs.readFileSync(path.join(dest, 'RTA Host Instrument.amxd'));
 assert.equal(bytes.readUInt32LE(28), bytes.length - 32);
 const device = JSON.parse(bytes.subarray(32, -1)).patcher;
 assert.equal(device.project.name, 'RTA Host Instrument');
 assert.equal(bytes.toString('ascii',8,12), 'iiii');
 assert.equal(device.project.amxdtype, bytes.readUInt32LE(8));
 const panel = device.boxes.find(({box}) => box.id === 'panel').box.patcher;
 const lab = JSON.parse(fs.readFileSync(path.join(dest, 'rnbo_drum_lab.maxpat'))).patcher;
 for (const target of [panel, lab]) assert.ok(target.boxes.some(({box}) => box.maxclass === 'inlet'));
 const textOf = (p,id) => p.boxes.find(({box}) => box.id === id).box.text;
 const wired = (p,src,out,dst,input) => p.lines.some(({patchline:l}) =>
  l.source[0] === src && l.source[1] === out && l.destination[0] === dst && l.destination[1] === input);
 assert.equal(textOf(device,'tempo'), 'live.observer tempo');
 assert.ok(wired(device,'song',0,'tempo',1) && wired(device,'tempo',0,'publish',0));
 assert.equal(textOf(device,'publish'), 's rta_live_tempo');
 const clockBox = panel.boxes.find(({box}) => box.id === 'clock').box;
 assert.equal(clockBox.name, 'time.maxpat');
 const clock = JSON.parse(fs.readFileSync(path.join(dest,clockBox.name))).patcher;
 assert.equal(textOf(clock,'live-phase'),'plugphasor~');
 assert.ok(wired(clock,'live-phase',0,'obj-32',0) && wired(clock,'live-phase',0,'obj-34',0));
 assert.equal(textOf(clock,'obj-32'),'send~ [time]phase');
 const channel = JSON.parse(fs.readFileSync(path.join(dest,'ch.maxpat'))).patcher;
 const speed = channel.boxes.find(({box}) => box.text === 'p speedcalc').box.patcher;
 assert.equal(textOf(speed,'obj-21'), 'r rta_live_tempo');
 assert.ok(wired(speed,'obj-21',0,'obj-1',0));
 assert.equal(textOf(device,'playing'),'live.observer is_playing');
 assert.ok(wired(device,'song',0,'playing',1));
 assert.ok(wired(device,'playing',0,'transition',0));
 assert.ok(wired(device,'transition',0,'stopped',0));
 assert.ok(wired(device,'stopped',0,'stop-all',0));
 assert.match(textOf(device,'stop-all'),/gridrouter liveTransportStop/);
 assert.doesNotMatch(fs.readFileSync(path.join(dest,'grid_router_io.maxpat'),'utf8'),/dsp takeover/);
 const player = JSON.parse(fs.readFileSync(path.join(dest,'pl.maxpat'))).patcher;
 assert.ok(wired(player,'obj-6',0,'obj-70',0));
 assert.ok(wired(player,'obj-channel-strip',0,'obj-41',0));
 assert.ok(wired(player,'obj-channel-strip',1,'obj-40',0));
 assert.ok(!player.boxes.some(({box})=>box.id==='obj-plugin-rack'));
 assert.ok(!fs.existsSync(path.join(dest,'mlr_plugin_slot.maxpat')));
 assert.ok(!fs.existsSync(path.join(dest,'mlr_plugin_service.maxpat')));
 const groups = JSON.parse(fs.readFileSync(path.join(dest,'output.maxpat'))).patcher;
 assert.equal(textOf(device,'output'), 'plugout~ @chans 34');
 const destinations = device.lines.map(line => line.patchline.destination)
  .filter(([id]) => id === 'output').map(([,inlet]) => inlet).sort((a,b) => a-b);
 assert.deepEqual(destinations,Array.from({length:34},(_,i) => i));
 for (const [index,voice] of ['kick','snare','hat','clap','tom','rim','bell','bass'].entries()) {
  const instrument = JSON.parse(fs.readFileSync(path.join(dest,'rnbo_'+voice+'.maxpat'))).patcher;
  for (const [ch,side] of ['left','right'].entries()) {
   const tap = voice+'-'+side;
   const bus = 'rnbo_'+voice+'_'+side;
   assert.ok(instrument.boxes.some(({box}) => box.text === 's~ '+bus));
   assert.equal(textOf(device,tap),'receive~ '+bus);
   assert.ok(wired(device,tap,0,'output',18+index*2+ch));
   assert.ok(wired(device,tap,0,'voice-mix-'+side,0));
   assert.equal(textOf(device,'voice-mix-'+side),'send~ dac'+(ch+1));
   const groupTap = 'group-'+(index+1)+'-'+side;
   assert.ok(wired(groups,'obj-24',ch+1,'live-stem-'+side,0));
   assert.equal(textOf(groups,'live-stem-'+side).replace('send~ #1','receive~ '+(index+1)),textOf(device,groupTap));
   assert.ok(wired(device,groupTap,0,'output',2+index*2+ch));
  }
 }
 const capture = JSON.parse(fs.readFileSync(path.join(dest, 'mlr_track_capture.maxpat'))).patcher;
 assert.equal(capture.boxes.find(({box}) => box.id === 'obj-counter-reset').box.text, 'set 0');
});

test('host installation keeps the previous runtime and detects damaged dependencies', t => {
 const {install,verify} = require('../scripts/install_rta_host');
 const home=fs.mkdtempSync(path.join(os.tmpdir(),'rta-install-'));
 t.after(()=>fs.rmSync(home,{recursive:true,force:true}));
 const folder=install(home);
 assert.ok(verify(folder));
 fs.appendFileSync(path.join(folder,'hud.js'),'// modified');
 assert.throws(()=>verify(folder),/Changed file: hud.js/);
 install(home);
 assert.ok(verify(folder));
 const backups=path.join(home,'Music/RTA/Host Backups');
 assert.ok(fs.readdirSync(backups).some(name=>fs.existsSync(path.join(backups,name,'previous','hud.js'))));
});

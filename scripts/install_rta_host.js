'use strict';
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const {buildHost,digest} = require('./build_rta_host');

const instrument = 'RTA Host Instrument.amxd';
function verify(folder) {
 const {revision,files} = JSON.parse(fs.readFileSync(path.join(folder,'HOST-BUILD.json')));
 for (const file of [instrument,'hud.js','rta_clip.js','rta_extract.js','mlr_session_manager.js','pl.maxpat','rnbo_drum_lab.maxpat']) {
  if (!files[file]) throw Error('Missing dependency: '+file);
 }
 for (const [name,expected] of Object.entries(files)) {
  if (path.basename(name)!==name || digest(path.join(folder,name))!==expected) throw Error('Changed file: '+name);
 }
 const bytes = fs.readFileSync(path.join(folder,instrument));
 if (bytes.toString('ascii',8,12)!=='iiii' || bytes.readUInt32LE(28)!==bytes.length-32) throw Error('Invalid instrument');
 return revision;
}

function install(home) {
 const dest=path.join(home,'Music/Ableton/User Library/Presets/Instruments/Max Instrument/RTA Host');
 const backups=path.join(home,'Music/RTA/Host Backups');
 fs.mkdirSync(backups,{recursive:true});
 fs.mkdirSync(path.dirname(dest),{recursive:true});
 const work=fs.mkdtempSync(path.join(backups,'install-'));
 const backup=path.join(work,'previous');
 const staged=path.join(work,'build');
 buildHost(staged);
 const revision=verify(staged);
 if (fs.existsSync(dest)) {
  if (!fs.lstatSync(dest).isDirectory() || !fs.existsSync(path.join(dest,instrument))) throw Error('Unrecognized destination '+dest);
  fs.renameSync(dest,backup);
  console.log('Previous host saved at',backup);
 }
 try { fs.renameSync(staged,dest); }
 catch(error) {
  if(fs.existsSync(backup)) fs.renameSync(backup,dest);
  throw error;
 }
 console.log('Installed',revision,path.join(dest,instrument));
 return dest;
}

if(require.main===module) install(os.homedir());
module.exports={verify,install};

'use strict';

const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const crypto = require('node:crypto');
const execFile = require('node:util').promisify(require('node:child_process').execFile);

// Cache exact source regions, including the file revision, outside the install folder.
async function extract(region, folder = path.join(os.homedir(),'Music','RTA','Live')) {
    const {file,start,end} = region;
    if (!path.isAbsolute(file) || !Number.isFinite(start) || !Number.isFinite(end) ||
        start < 0 || end <= start) throw Error('Invalid clip region');
    const source = await fs.promises.stat(file);
    if (!source.isFile()) throw Error('Select a local audio clip');
    const key = crypto.createHash('sha256').update(JSON.stringify([file,source.size,source.mtimeMs,start,end]))
        .digest('hex').slice(0,16);
    const name = path.parse(file).name.slice(0,50);
    const target = path.join(folder,name+'-'+key+'.wav');
    if (fs.existsSync(target)) return target;
    const binary = ['/opt/homebrew/bin/ffmpeg','/usr/local/bin/ffmpeg','/usr/bin/ffmpeg'].find(f=>fs.existsSync(f));
    if (!binary) throw Error('Install FFmpeg to grab Live clips');
    await fs.promises.mkdir(folder,{recursive:true});
    const temp = path.join(folder,'.'+crypto.randomUUID()+'.wav');
    try {
        await execFile(binary,['-nostdin','-v','error','-protocol_whitelist','file','-ss',String(start),
            '-i',file,'-t',String(end-start),'-map','0:a:0','-map_metadata','-1','-ac','2','-c:a','pcm_f32le',temp]);
        if ((await fs.promises.stat(temp)).size <= 128) throw Error('Empty clip');
        await fs.promises.rename(temp,target);
        return target;
    } catch (error) {
        await fs.promises.rm(temp,{force:true});
        throw Error('Cannot extract this region. Check the audio file and markers in Live.');
    }
}
module.exports = {extract};

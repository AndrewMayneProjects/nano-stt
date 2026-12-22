// Run the embedded worker with its actual WebAssembly and the site's saved 16 kHz clips.
// This is a release consistency check. No browser, network or npm dependencies.
import {readFileSync} from 'node:fs';
import {gunzipSync} from 'node:zlib';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';

const read = name => readFileSync(new URL(name, import.meta.url));
const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const manifest = JSON.parse(read('manifest.json'));
const clips = JSON.parse(gunzipSync(read('site/examples.json.gz')));
assert.equal(clips.length, 48);
const site=JSON.parse(read('docs/index.html').toString().split('id="bundle">')[1].split('</script>')[0]);

function unpack(bytes, spec) {
  const payload = Buffer.alloc(spec.length);
  for (let i=0, p=spec.start; i<payload.length;) {
    let n=Math.min(spec.block, payload.length-i);
    let acc=0n;
    for (let k=0; k<=n; k++) {
      const v=bytes[p++];
      acc=acc*255n+BigInt(v-(v>13?1:0));
    }
    for (;n>0; n--) {
      payload[i++]=Number(acc&255n);
      acc >>= 8n;
    }
    assert.equal(acc,0n);
  }
  return payload;
}

for (const [index,tag] of ['500K','1M'].entries()) {
  const m=manifest[tag], raw=read('apps/Nano-STT-'+tag+'.html');
  assert.equal(hash(raw),m.sha256);
  assert.deepEqual(raw,Buffer.from(site.models[index].html,'base64'));
  assert.ok(raw.length < (index ? 1000000 : 500000));
  const buf=unpack(raw,m);
  assert.equal(hash(buf),m.payload);
  const [screen,main,worker] = gunzipSync(buf.subarray(0,m.app)).toString().split('\0');
  assert.ok(screen.includes('Nano STT') && main.includes('Nano STT.txt'));
  assert.equal(hash(worker),m.worker_sha256);
  const voice=buf.subarray(m.app,m.app+m.voice);
  assert.equal(hash(voice),m.voice_sha256);
  assert.deepEqual(gunzipSync(buf.subarray(m.app+m.voice)), read('LICENSE'));
  const scope={};
  let response;
  const load = async name => {
    assert.equal(name,'voice.bin');
    return new Response(voice);
  };
  new Function('self','postMessage','fetch',worker)(scope, data=>{response=data},load);
  await scope.onmessage({data:'voice.bin'});
  assert.ok(response.ready, response.error);
  for (const clip of clips) {
    const pcm=Buffer.from(clip.audio,'base64');
    const samples=new Float32Array(pcm.length/2);
    for(let i=0; i<samples.length; i++) samples[i]=pcm.readInt16LE(i*2)/32768;
    response=null;
    await scope.onmessage({data:samples});
    assert.equal(response.text,clip.saved[index],tag+' '+clip.key+' '+(response.error || response.text));
  }
  console.log(tag, raw.length, 'bytes, all',clips.length,'saved transcripts reproduced');
}

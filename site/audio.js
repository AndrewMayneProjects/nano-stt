const rate=16000;
let clip=-1,take,answers,ctx,source,progress=0,startTime=0,raf,peaks=[],working=false,mic=null,waiting=false;
const clock=t=>Math.floor(t/60)+':'+String(Math.floor(t%60)).padStart(2,'0');
const notice=s=>{$('notice').textContent=s;$('notice').hidden=!s};
const icon=(id,ref)=>$(id).querySelector('use').setAttribute('href','#'+ref);
const tokens=s=>s.toLowerCase().replaceAll('’',"'").match(/[a-z0-9]+(?:'[a-z0-9]+)*/g)||[];
function highlight(el,ref,hyp,limit=Infinity){
  const a=tokens(ref),b=tokens(hyp);
  const n=a.length,m=b.length;
  el.textContent=hyp||'No speech detected';
  if(!n||n*m>3000000||n+m>10000)return '';
  const cost=Array.from({length:n+1},()=>new Uint32Array(m+1));
  for(let i=0;i<=n;i++)cost[i][0]=i;
  for(let j=0;j<=m;j++)cost[0][j]=j;
  for(let i=1;i<=n;i++)for(let j=1;j<=m;j++)
    cost[i][j]=Math.min(cost[i-1][j-1]+(a[i-1]!==b[j-1]),cost[i][j-1]+1,cost[i-1][j]+1);
  const parts=[];
  let i=n,j=m;
  while(i||j){
    if(i&&j&&cost[i][j]===cost[i-1][j-1]+(a[i-1]!==b[j-1])){
      i--;j--;parts.push(a[i]===b[j]?b[j]:node('mark',b[j]));
    }else if(i&&cost[i][j]===cost[i-1][j]+1)parts.push(node('del',a[--i]));
    else parts.push(node('mark',b[--j],'extra'));
  }
  el.replaceChildren();
  // Reveal saved words in reference order even when one transcript skips or adds a word.
  let shown=0;
  for(const word of parts.reverse()){
    const token=typeof word==="string"?node("span",word):word;
    if(shown===limit-1)token.classList.add("activeWord");
    if(el.hasChildNodes())el.append(' ');
    el.append(token);
    if(!token.classList.contains('extra'))shown++;
  }
  return cost[n][m]===0?'Exact match':cost[n][m]+(cost[n][m]===1?' error':' errors');
}
// Hand-timed cues for the original six clips. Other cues follow the audio envelope.
const wordCues={
  '174-168635-0014':[0,1.08,1.32,1.55,1.84,2.06,3.27,3.49,3.69,3.85],
  '2412-153954-0022':[0,.65,1.02,1.27,1.7,1.86,2.03,2.26,2.40,2.71,2.85],
  '174-168635-0011':[0,1.48,1.84,2.45,2.68,3.1,3.3,3.8],
  '2035-147961-0031':[0,.88,1.38,1.51,1.69,2,2.3,2.64],
  '1272-128104-0001':[0,.79,.91,1.25,1.8,2.16,2.34,3.28,3.46,3.97],
  '5694-64029-0014':[0,.74,1.38,1.57,2.68,2.82,3.04]
};
const sampleDirection=$('direction').textContent,sampleHeading=$('trytitle').textContent;
let lastSample=0,personal=null,visibleWords=-1,revealed=false;
function showLines(){
  const sample=clip>=0,full=true;
  $('outputs').hidden=sample?!full&&!source&&progress===0:!answers&&!working;
  $('refRow').hidden=sample||!answers;
  $('reference').hidden=!sample||!full;
  $('reveal').hidden=true;
  if($('outputs').hidden)return;
  const ref=sample?data.clips[clip].text:$('ownRef').value;
  let count=Infinity;
  if(sample&&!revealed&&progress<1){
    const item=data.clips[clip];
    count=(wordCues[item.key]||item.cues).filter(t=>t<=progress*take.length/rate).length;
    if(count===visibleWords)return;
  }
  visibleWords=count;
  if(sample&&full)$('bookText').textContent=ref;
  for(let i=0;i<2;i++){
    const line=$('line'+i),score=$('score'+i);
    $('copy'+i).disabled=!full||!answers?.[i];
    line.classList.toggle('speaking',!full);
    if(!answers){
      line.textContent='Transcribing…';score.textContent='';
    }else{
      const result=highlight(line,ref,answers[i],count);
      score.textContent=full?result:'';
    }
  }
}
function showPlayer(){
  const box=$('listen').getBoundingClientRect();
  const longClip=clip>=0&&innerWidth<700&&data.clips[clip].text.length>75;
  if(box.top<65||box.bottom+60>innerHeight||longClip)$('listen').scrollIntoView({block:longClip||box.height+140>innerHeight?'start':'center'});
}
$('ownRef').oninput=showLines;
for(let i=0;i<2;i++)$('copy'+i).onclick=async()=>{
  try{
    await navigator.clipboard.writeText(answers[i]);icon('copy'+i,'check');
    setTimeout(()=>icon('copy'+i,'copy'),1400);
  }catch{
    const r=document.createRange();r.selectNodeContents($('line'+i));getSelection().removeAllRanges();getSelection().addRange(r);
    notice('Transcript selected. Use Copy to finish.');
  }
};
function playLabel(){
  const label=source?'Pause':progress>=1?'Replay':progress?'Resume':clip>=0?'Play':'Play audio';
  $('listenBtn').querySelector('span').textContent=label;
  icon('listenBtn',source?'pause':'play');
}
function controls(){
  const locked=!!(mic||waiting||working),sample=clip>=0;
  for(const k of ['prev','nextBtn','switchAudio','upload','cosette','browse','run'])$(k).disabled=locked;
  $('trytitle').textContent=sample?sampleHeading:'Compare a recording';
  $('switchAudio').querySelector('span').textContent=sample?'Record or open a file':'Listen to examples';
  icon('switchAudio',sample?'mic':'list');
  $('direction').textContent=sample?sampleDirection:
    answers?'Enter what you said below to highlight any errors.':
    mic?'Press Stop recording when you’re done.':
    waiting||working?'':take?'Transcribe runs both builds on the same recording.':
    'Drop an audio file here or record a take.';
  $('direction').hidden=!$('direction').textContent;
  $('ownActions').hidden=sample;
  $('browse').hidden=$('skip').hidden=$('sampleFoot').hidden=!sample;
  $('transport').hidden=!take;
  $('sourceTitle').hidden=sample||!take;
  $('listenBtn').disabled=$('seek').disabled=!take||!!(mic||waiting);
  $('record').disabled=working;
  $('record').classList.toggle('active',!!mic);
  $('record').querySelector('span').textContent=waiting?'Cancel':mic?'Stop recording':'Record';
  icon('record',mic?'stop':'mic');
  $('proceed').hidden=sample||!take||!!answers||locked;
  playLabel();
}
function canvasSize(c){
  const rect=c.getBoundingClientRect(),dpr=Math.min(2,devicePixelRatio||1);
  const w=Math.max(1,Math.round(rect.width*dpr)),h=Math.max(1,Math.round(rect.height*dpr));
  const changed=c.width!==w||c.height!==h;
  if(changed){c.width=w;c.height=h}
  return [c.getContext('2d'),w,h,dpr,changed];
}
function paintWave(){
  if(!take)return;
  const [g,w,h,d,changed]=canvasSize($('wave'));
  const n=Math.max(1,Math.floor(w/(d*4)));
  if(changed||peaks.length!==n){
    peaks=[];let top=.0001;
    for(let i=0;i<n;i++){
      let mag=0,end=Math.floor((i+1)*take.length/n);
      for(let p=Math.floor(i*take.length/n);p<end;p++)mag=Math.max(mag,Math.abs(take[p]));
      peaks.push(mag);top=Math.max(top,mag);
    }
    peaks=peaks.map(v=>Math.pow(v/top,.66));
  }
  g.globalAlpha=1;g.clearRect(0,0,w,h);g.lineCap='round';g.lineWidth=d*2.1;
  const style=getComputedStyle($('wave'));
  const played=style.getPropertyValue('--accent'),unplayed=style.getPropertyValue('--paper');
  for(let i=0;i<n;i++){
    let y=Math.max(.4*d,peaks[i]*h*.45),x=(i+.5)*w/n;
    g.strokeStyle=i/n<progress?played:unplayed;
    g.beginPath();g.moveTo(x,h/2-y);g.lineTo(x,h/2+y);g.stroke();
  }
}
function position(p){
  progress=Math.min(1,Math.max(0,p));$('seek').value=progress;
  const seconds=progress*take.length/rate;
  $('elapsed').textContent=clock(progress>=1?Math.ceil(seconds):seconds);
  $('seek').setAttribute('aria-valuetext',seconds.toFixed(1)+' seconds');
  paintWave();
  if(clip>=0&&!revealed&&visibleWords!==Infinity)showLines();
  if(!source)playLabel();
}
function halt(){
  cancelAnimationFrame(raf);
  if(source){source.onended=null;source.stop();source.disconnect();source=null}
  playLabel();
}
function play(){
  try{
    if(!take||mic||waiting)return;
    halt();
    if(progress>=1)progress=0;
    if(clip>=0)revealed=false;
    visibleWords=-1;
    ctx??=new AudioContext();
    ctx.resume().catch(()=>{halt();notice('Your browser couldn’t play the audio.')});
    const b=ctx.createBuffer(1,take.length,rate);b.copyToChannel(take,0);
    source=ctx.createBufferSource();source.buffer=b;source.connect(ctx.destination);
    const off=progress*b.duration;startTime=ctx.currentTime-off;
    source.onended=()=>{source.disconnect();source=null;halt();position(1)};
    source.start(0,off);playLabel();
    const tick=()=>{if(source){position((ctx.currentTime-startTime)/b.duration);raf=requestAnimationFrame(tick)}};
    tick();if(clip>=0)showPlayer();
  }catch{halt();notice('Your browser couldn’t play the audio.')}
}
$('listenBtn').onclick=()=>source?halt():play();
$('seek').oninput=()=>{
  const playing=!!source;halt();visibleWords=-1;revealed=false;
  position(Number($('seek').value));if(playing&&progress<1)play();
};
$('reveal').onclick=()=>{revealed=true;showLines();showPlayer()};
new ResizeObserver(paintWave).observe($('wave'));
function loadTake(x,title,index=-1,prior=null){
  halt();notice('');clip=index;take=x;peaks=[];progress=0;visibleWords=-1;revealed=false;
  if(clip>=0){
    lastSample=clip;
    $('sampleLabel').textContent=(clip+1)+' of '+data.clips.length;
    $('clipCredit').textContent='LibriSpeech · Reader '+data.clips[clip].key.split('-')[0]+' · Saved transcripts';
  }
  $('sourceTitle').textContent=title;
  answers=clip<0?prior?.answers:data.clips[clip].saved;
  $('ownRef').value=prior?.ref||'';
  controls();
  if(take){$('duration').textContent=clock(Math.ceil(take.length/rate));position(0)}
  showLines();
}
function example(i,autoplay=true){
  if(clip<0&&take)personal={take,title:$('sourceTitle').textContent,answers,ref:$('ownRef').value};
  const item=data.clips[i];
  loadTake(Float32Array.from(new Int16Array(decode(item.audio).buffer),s=>s/32768),item.title,i);
  if(autoplay)play();
  else{revealed=true;showLines()}
}
$('switchAudio').onclick=()=>{
  if(clip>=0)loadTake(personal?.take,personal?.title||'',-1,personal);
  else example(lastSample,false);
  showPlayer();
};
$('prev').onclick=()=>example(clip<=0?data.clips.length-1:clip-1);
$('nextBtn').onclick=()=>example((clip+1)%data.clips.length);
$('cosette').onclick=()=>example(0);
$('browse').querySelector('span').textContent='Browse '+data.clips.length+' clips';
const clipRows=data.clips.map((item,i)=>{
  const button=node('button'),reader=item.key.split('-')[0];
  const icon=node('span',null,'rowIcon');
  icon.append($('cosette').querySelector('svg').cloneNode(true));
  button.append(icon,node('span',item.title,'excerpt'),node('small','Reader '+reader),node('small',item.duration.toFixed(1)+' s'));
  button.onclick=()=>{
    $('clipPicker').close();
    example(i);
    $('listenBtn').focus({preventScroll:true});
  };
  $('clipList').append(button);
  return {button,reader,text:item.text};
});
function filterClips(){
  const term=tokens($('clipSearch').value).join(' ');
  let count=0;
  const readers=new Set();
  clipRows.forEach(({button,reader,text},i)=>{
    button.setAttribute('aria-current',String(i===clip));
    button.hidden=!(text.includes(term)||reader.includes(term));
    if(!button.hidden){count++;readers.add(reader)}
  });
  $('clipCount').textContent=count?count+(count===1?' clip':' clips')+' · '+readers.size+(readers.size===1?' reader':' readers'):'No matching clips';
  $('clipList').scrollTop=0;
}
$('browse').onclick=()=>{
  halt();$('clipSearch').value='';filterClips();
  $('clipPicker').showModal();
  clipRows[clip].button.scrollIntoView({block:'nearest',behavior:'instant'});
};
$('clipSearch').oninput=filterClips;
// The README opens the recorder without requesting microphone permission on load.
if(new URLSearchParams(location.search).get('try')==='1')loadTake(null,'');
else example(0,false);
async function openAudio(file,label){
  if(!file||mic||working||waiting)return;
  halt();notice('Opening audio…');working=true;controls();
  try{
    const b=await new OfflineAudioContext(1,1,rate).decodeAudioData(await file.arrayBuffer());
    if(b.length<1600)throw Error();
    const x=new Float32Array(b.length);
    for(let ch=0;ch<b.numberOfChannels;ch++){
      const y=b.getChannelData(ch);
      for(let i=0;i<x.length;i++)x[i]+=y[i]/b.numberOfChannels;
    }
    working=false;loadTake(x,label);
  }catch{notice('Could not read this audio. Try a longer recording or open a WAV or MP3 file.')}
  finally{working=false;controls()}
}
$('upload').onclick=()=>$('file').click();
$('file').onchange=e=>{const f=e.target.files[0];e.target.value='';if(f)openAudio(f,f.name)};
window.addEventListener('dragover',e=>{if(e.dataTransfer.types.includes('Files')){e.preventDefault();$('listen').classList.add('drop')}});
window.addEventListener('dragleave',e=>{if(!e.relatedTarget)$('listen').classList.remove('drop')});
window.addEventListener('drop',e=>{
  if(!e.dataTransfer.files.length)return;
  e.preventDefault();$('listen').classList.remove('drop');
  const f=e.dataTransfer.files[0];openAudio(f,f.name);$('listen').scrollIntoView({block:'center'});
});
// Capture PCM rather than routing a take through a lossy media codec.
let requestId=0,pendingInput=null;
function closeInput(input){
  if(!input)return;
  clearInterval(input.timer);
  input.stream?.getTracks().forEach(track=>{track.onended=null;track.stop()});
  input.source?.disconnect();input.node?.disconnect();
  input.context?.close().catch(()=>{});
}
async function finishInput(){
  const current=mic;
  if(!current||working)return;
  working=true;mic=null;controls();
  const {node,source,blocks,context,id}=current;
  try{
    source.disconnect();
    if(node.port)await new Promise(resolve=>{
      node.port.onmessage=e=>{if(e.data)blocks.push(e.data);else resolve()};
      node.port.postMessage(0);
      setTimeout(resolve,250);
    });
    closeInput(current);
    const length=blocks.reduce((n,b)=>n+b.length,0);
    if(length<context.sampleRate*.1)throw Error('Record a longer sample.');
    const buf=new AudioBuffer({length,sampleRate:context.sampleRate,numberOfChannels:1});
    let offset=0;
    for(const block of blocks){buf.copyToChannel(block,0,offset);offset+=block.length}
    const offline=new OfflineAudioContext(1,Math.ceil(length*rate/context.sampleRate),rate);
    const input=offline.createBufferSource();
    input.buffer=buf;input.connect(offline.destination);input.start();
    const mono=(await offline.startRendering()).getChannelData(0).slice();
    if(id===requestId)loadTake(mono,'Recording');
  }catch(e){notice('Could not capture that take. Try a longer recording.')}
  finally{closeInput(current);working=false;controls()}
}
$('record').onclick=async()=>{
  if(waiting){
    requestId++;waiting=false;closeInput(pendingInput);pendingInput=null;notice('');controls();return;
  }
  if(mic)return finishInput();
  if(working)return;
  halt();
  if(!navigator.mediaDevices?.getUserMedia){notice('Microphone unavailable. Choose an audio file.');return}
  const id=++requestId,current={id,blocks:[]};
  pendingInput=current;
  waiting=true;controls();notice('Waiting for microphone access…');
  try{
    const a=current.context=new AudioContext();
    const opening=a.resume().then(()=>true,()=>false);
    current.stream=await navigator.mediaDevices.getUserMedia({audio:{
      channelCount:1,noiseSuppression:false,echoCancellation:false,autoGainControl:false
    }});
    if(id!==requestId){closeInput(current);return}
    if(!await opening)throw Error();
    const input=current.source=a.createMediaStreamSource(current.stream);
    if(a.audioWorklet){
      const processor="registerProcessor('samples',class extends AudioWorkletProcessor{constructor(){super();this.v=new Float32Array(2048);this.i=0;this.port.onmessage=()=>{this.stopped=true;this.port.postMessage(this.v.slice(0,this.i));this.port.postMessage(0)}}process([ch]){if(this.stopped)return false;if(ch&&ch[0])for(let v of ch[0]){this.v[this.i++]=v;if(this.i===this.v.length){this.port.postMessage(this.v);this.i=0}}return true}})";
      const blob=URL.createObjectURL(new Blob([processor],{type:'text/javascript'}));
      try{await a.audioWorklet.addModule(blob)}finally{URL.revokeObjectURL(blob)}
      current.node=new AudioWorkletNode(a,'samples',{outputChannelCount:[1]});
      current.node.port.onmessage=e=>{if(e.data)current.blocks.push(e.data)};
    }else{
      current.node=a.createScriptProcessor(2048,1,1);
      current.node.onaudioprocess=e=>current.blocks.push(e.inputBuffer.getChannelData(0).slice());
    }
    if(id!==requestId){closeInput(current);return}
    const track=current.stream.getAudioTracks()[0];
    if(track.readyState==='ended')throw Error();
    track.onended=()=>{if(mic===current)finishInput()};
    input.connect(current.node);current.node.connect(a.destination);
    pendingInput=null;mic=current;waiting=false;controls();
    const start=performance.now();
    const update=()=>notice('Recording · '+clock((performance.now()-start)/1000));
    current.timer=setInterval(update,300);update();
  }catch(e){
    closeInput(current);
    if(id===requestId){
      pendingInput=null;waiting=false;mic=null;controls();
      notice(e.name==='NotAllowedError'?'Microphone access blocked. Check browser permissions.':'Microphone unavailable. Choose an audio file.');
    }
  }
};
window.addEventListener('pagehide',()=>{
  halt();requestId++;waiting=false;closeInput(mic);closeInput(pendingInput);pendingInput=mic=null;controls()
});

// Decode the existing self-contained HTML package, keeping its embedded recognizer intact.
// A visitor must explicitly request inference. Selecting or playing examples never starts a worker.
async function startWorker(model){
  const raw=decode(model.html),body=new Uint8Array(model.length);
  for(let p=0,r=model.start;p<body.length;){
    let size=Math.min(model.block,body.length-p),number=0n;
    for(let j=0;j<=size;j++){
      const v=raw[r++];number=number*255n+BigInt(v-(v>13?1:0));
    }
    while(size--){body[p++]=Number(number&255n);number>>=8n}
  }
  const digest=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',body)),v=>v.toString(16).padStart(2,'0')).join('');
  if(digest!==model.payload)throw Error('Package integrity check failed');
  const packed=new Blob([body.subarray(0,model.app)]);
  const code=(await new Response(packed.stream().pipeThrough(new DecompressionStream('gzip'))).text()).split('\0')[2];
  const worker=new Worker('data:text/javascript;charset=utf-8,'+encodeURIComponent(code));
  const send=(message,transfers=[])=>new Promise((ok,no)=>{
    worker.onmessage=e=>e.data.error?no(Error(e.data.error)):ok(e.data);
    worker.onerror=e=>{e.preventDefault();no(Error('Browser worker unavailable.'))};
    worker.postMessage(message,transfers);
  });
  try{
    const v=body.subarray(model.app,model.app+model.voice);
    const voice=await new Promise((ok,no)=>{const r=new FileReader();r.onload=()=>ok(r.result);r.onerror=no;r.readAsDataURL(new Blob([v],{type:'application/octet-stream'}))});
    if(!(await send(voice)).ready)throw Error('Could not load the model.');
    return {send,close:()=>worker.terminate()};
  }catch(e){worker.terminate();throw e}
}
function cut(x,i,limit){
  if(x.length-i<=limit)return x.length;
  let best=Infinity,end=i+rate*25;
  for(let j=i+rate*16;j<i+rate*30;j+=320){
    let power=0;
    for(let t=j-800;t<j+800;t+=2)power+=x[t]*x[t];
    if(power<best){best=power;end=j}
  }
  return end;
}
$('run').onclick=async()=>{
  if(working||mic||waiting||clip>=0||!take)return;
  working=true;controls();notice('Loading both models…');showLines();
  const jobs=[];
  try{
    for(const m of data.models)jobs.push(await startWorker(m));
    const done=[0,0];
    answers=await Promise.all(jobs.map(async(job,j)=>{
      const parts=[];
      for(let i=0;i<take.length;){
        const end=cut(take,i,data.models[j].limit);
        const chunk=take.slice(i,end);
        notice('Transcribing… '+Math.floor(50*(done[0]+done[1])/take.length)+'%');
        const part=await job.send(chunk,[chunk.buffer]);
        parts.push(part.text);
        i=done[j]=end;
      }
      return parts.join(' ').trim();
    }));
    notice('');
  }catch{notice('This browser couldn’t run both models. Try Chrome or Safari, or download the individual apps below.')}
  finally{jobs.forEach(j=>j.close());working=false;showLines();controls()}
};


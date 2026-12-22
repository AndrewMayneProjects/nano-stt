'use strict';
const $=id=>document.getElementById(id);
const data=JSON.parse($('bundle').textContent);
$('bundle').remove();
const format=n=>n.toLocaleString('en-US');
const decode=s=>Uint8Array.from(atob(s),c=>c.charCodeAt(0));
const node=(type,text,cls)=>{
  const el=document.createElement(type);
  if(text!=null) el.textContent=text;
  if(cls) el.className=cls;
  return el;
};
function save(name,contents,type){
  const a=node('a'),url=URL.createObjectURL(new Blob([contents],{type}));
  a.download=name;a.href=url;document.body.append(a);a.click();a.remove();
  setTimeout(()=>URL.revokeObjectURL(url),30000);
}
const inks={large:'var(--paper)',small:'var(--accent)',baseline:'#94948f'};
function displayComparison({dataset,words,clips,comparisons,apps}){
  const [moonshine,aurora]=comparisons;
  $('moonshineSource').href=moonshine.url;
  $('auroraSource').href=aurora.url;
  const [small,large]=data.models;
  const systems=[
    ...comparisons.map(r=>({...r,color:'baseline',size:Number((r.bytes/1e6).toFixed(2))+' MB'})),
    {...apps[0],name:'Nano STT',size:'1 MB',color:'large',bytes:large.size,file:'Complete HTML app'},
    {...apps[1],name:'Nano STT',size:'500 KB',color:'small',bytes:small.size,file:'Complete HTML app'}
  ];
  const csv=[['System','File contents','File bytes','Dataset','Scoring','Speakers','Clips','Reference words','Word errors','Word error rate (%)','Build or decoding']];
  for(const p of data.charts.panels){
    const r=systems[p.index];
    csv.push([p.index>1?r.name+' '+r.size:r.name,r.file,r.bytes,p.dataset,p.metric,p.speakers,p.clips,p.words,p.errors,(100*p.errors/p.words).toFixed(6),p.index===1?(p.dataset===dataset?'greedy':'two offsets, beam 6'):p.index===0?'whole utterance':data.models[3-p.index].tag]);
  }
  function refresh(){
    const set=$('panel').value,method=$('metric').value;
    const rows=data.charts.panels.filter(x=>x.dataset===set&&x.metric===method).sort((a,b)=>a.index-b.index);
    const {clips,words,speakers}=rows[0],max=Math.ceil(Math.max(...rows.map(r=>100*r.errors/words))/5)*5;
    $('bars').replaceChildren();
    $('corpus').textContent=set+' · '+speakers+' speakers';
    $('observation').textContent=set===dataset?'LibriSpeech dev-clean. We used these 40 readers to choose the two builds.':set.includes('other')?'LibriSpeech dev-other. The 1 MB app and Moonshine were effectively tied on 33 new readers.':'AMI headset recordings. Moonshine made fewer errors for all 16 speakers. Only these two systems were tested here.';
    $('studyNote').textContent=format(clips)+' clips · '+format(words)+' reference words';
    for(const {index,errors} of rows){
      const {name,file,bytes,color,size}=systems[index],rate=100*errors/words;
      const bar=node('div',null,'bar'),track=node('div',null,'track'),fill=node('div'),fileSize=node('span',size,'bar-size');
      bar.style.setProperty('--ink',inks[color]);
      track.setAttribute('aria-hidden','true');
      fill.style.width=100*rate/max+'%';track.append(fill);
      fileSize.title=file+' · '+format(bytes)+' bytes';
      bar.title=format(errors)+' errors / '+format(words)+' words';
      bar.append(node('span',name,'bar-name'),fileSize,track,node('b',rate.toFixed(2)+'%'));
      $('bars').append(bar);
    }
  }
  $('panel').onchange=$('metric').onchange=refresh;
  refresh();
  $('csv').onclick=()=>save('Nano-STT-results.csv',csv.map(r=>r.map(c=>'"'+String(c??'').replaceAll('"','""')+'"').join(',')).join('\r\n'),'text/csv');
}
displayComparison(data.charts);
$('fileCounts').textContent='500K uses '+format(data.models[0].size)+' bytes. 1M uses '+format(data.models[1].size)+'.';
const components=[
  ['Audio model','var(--paper)','The audio model matches sounds to parts of words.'],
  ['Language model','var(--accent)','The language model uses the words so far to predict what comes next.'],
  ['Spelling','#989790','The decoder checks spellings against a list of words.'],
  ['App & decoder','#61615f','This includes the controls, the code that picks the transcript, and the license.']
];
const sizeCaption=$('bytes').textContent;
let selectedPart=null;
function selectPart(index){
  selectedPart=selectedPart===index?null:index;
  for(const button of document.querySelectorAll('#sizes button')){
    const active=selectedPart===Number(button.dataset.part);
    button.setAttribute('aria-pressed',String(active));
    button.classList.toggle('off',selectedPart!==null&&!active);
  }
  if(selectedPart===null){$('bytes').textContent=sizeCaption;return}
  const [a,b]=data.models.map(m=>format(m.parts[index]));
  $('bytes').textContent=components[index][2]+' '+b+' bytes in the 1 MB app and '+a+' in the 500 KB app.';
}
function partButton(index){
  const button=node('button');
  button.type='button';
  button.dataset.part=index;
  button.style.setProperty('--ink',components[index][1]);
  button.setAttribute('aria-pressed','false');
  button.onclick=()=>selectPart(index);
  return button;
}
data.models.forEach((model,i)=>{
  const stack=node('div',null,'stack'),row=node('div'),size=i?'1 MB':'500 KB';
  stack.append(size,row);
  model.parts.forEach((n,j)=>{
    const piece=partButton(j);
    piece.style.width=n/10000+'%';
    const label=components[j][0]+' · '+format(n)+' bytes';
    piece.title=label;
    piece.setAttribute('aria-label',size+' app · '+label);
    if(n>=70000)piece.append(node('span',Math.round(n/1000)+' KB'));
    row.append(piece);
  });
  $('parts').prepend(stack);
  $('get'+i).querySelector('small').textContent=format(model.size)+' bytes';
  $('get'+i).onclick=()=>save('Nano-STT-'+(i?'1M':'500K')+'.html',decode(model.html),'text/html');
});
components.forEach(([name],i)=>{
  const button=partButton(i);
  button.append(node('i'),name);$('legend').append(button);
});
for(let i=0;i<32;i++){
  const line=document.createElementNS('http://www.w3.org/2000/svg','path');
  const y=2+Math.abs(Math.sin(i*.25)*Math.cos(i*.69))*19;
  line.setAttribute('d','M'+(i*5+2)+' '+(24-y)+'v'+(2*y));$('signal').append(line);
}
document.querySelectorAll('a[href^="https://"]').forEach(a=>{a.target='_blank';a.rel='noopener noreferrer'});
$('credits').onclick=()=>{
  $('licensing').querySelector('pre').textContent=data.clips.map(c=>c.title+' · LibriSpeech dev-clean '+c.key).join('\n')+'\n\n'+data.licenses;
  $('licensing').showModal();
};
document.querySelectorAll('[data-close]').forEach(b=>b.onclick=()=>b.closest('dialog').close());
document.querySelectorAll('dialog').forEach(d=>d.onclick=e=>{
  const box=d.getBoundingClientRect();
  if(e.target===d&&(e.clientX<box.left||e.clientX>box.right||e.clientY<box.top||e.clientY>box.bottom))d.close();
});
$('notes').hidden=!new URLSearchParams(location.search).has('review');
const key='nano-stt-notes-v1', notes={};
try{Object.assign(notes,JSON.parse(localStorage.getItem(key)||'{}'))}catch{}
const getNotes=()=>Object.entries(notes).filter(([,n])=>n.trim()).map(([s,n])=>'## '+s+'\n\n'+n.trim()).join('\n\n');
function notesState(){
  $('export').disabled=!getNotes();
  $('notes').classList.toggle('filled',!!getNotes());
}
notesState();
let lastSection, lastOffset;
$('section').onchange=()=>{
  lastSection=$('section').selectedIndex;
  $('note').value=notes[$('section').value]||'';
};
$('review').addEventListener('close',()=>{lastOffset=window.scrollY});
$('notes').onclick=()=>{
  const sections=[...document.querySelectorAll('main > section')];
  let index=sections.findIndex(s=>s.getBoundingClientRect().bottom>innerHeight*.38);
  if(lastOffset!=null&&Math.abs(window.scrollY-lastOffset)<60)index=lastSection;
  $('section').selectedIndex=index<0?sections.length:index;$('section').onchange();
  $('review').showModal();$('note').focus({preventScroll:true});
};
$('note').oninput=()=>{
  notes[$('section').value]=$('note').value;notesState();
  try{localStorage.setItem(key,JSON.stringify(notes));$('saveStatus').textContent='Saved in this browser'}
  catch{$('saveStatus').textContent='Session only · Export before leaving'}
};
$('export').onclick=()=>save('Nano STT notes.md','# Nano STT\n\n'+getNotes()+'\n','text/markdown');

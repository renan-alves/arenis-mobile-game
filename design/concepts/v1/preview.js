"use strict";
(() => {
  const $ = selector => document.querySelector(selector);
  const $$ = selector => [...document.querySelectorAll(selector)];
  const mascot = $("#mascot"), stream = $("#stream"), board = $("#bottles");
  const state = {shape:"a",theme:"light",x:0,y:0,tx:0,ty:0,until:0,blink:-1000,nextBlink:3400,busy:false,pourStart:0};
  const reduced = matchMedia("(prefers-reduced-motion: reduce)").matches;
  $("#auto-motion").checked = !reduced;
  const eyes = '<g class="mascot-eyes" id="eyes"><rect x="48" y="58" width="7.5" height="17" rx="3.75"/><rect x="72.5" y="58" width="7.5" height="17" rx="3.75"/></g>';
  const mini = key => `<svg viewBox="0 0 128 128" aria-hidden="true"><path d="${Study.paths[key]}" class="mascot-body"/>${eyes.replace(' id="eyes"','')}</svg>`;
  for (const element of $$("[data-icon]")) element.innerHTML = `<svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">${Study.icons[element.dataset.icon]}</svg>`;
  for (const button of $$("[data-shape]")) {
    button.querySelector('.mini-mascot').innerHTML = mini(button.dataset.shape);
    button.addEventListener('click',()=>setShape(button.dataset.shape));
  }
  function setShape(key) {
    if (!Study.paths[key]) return;
    state.shape = key;
    mascot.innerHTML = `<path id="body" d="${Study.paths[key]}" class="mascot-body"/>${eyes}`;
    for (const button of $$("[data-shape]")) button.setAttribute('aria-pressed',String(button.dataset.shape===key));
  }
  function setTheme(theme) {
    state.theme=theme; document.body.dataset.theme=theme;
    for (const button of $$("[data-theme-option]")) button.setAttribute('aria-pressed',String(button.dataset.themeOption===theme));
  }
  for (const button of $$("[data-theme-option]")) button.addEventListener('click',()=>setTheme(button.dataset.themeOption));
  $("#soft-fill").addEventListener('change',()=>{document.body.dataset.fill=$("#soft-fill").checked?'soft':'outline';});
  function renderBottles(moved=false) {
    const colors=moved ? [['coral','aqua'],['aqua','coral','aqua'],['coral']] : [['coral','aqua','coral'],['aqua','coral','aqua'],[]];
    for (const [index,button] of $$("[data-bottle]").entries()) {
      let units='';
      for (const [j,color] of colors[index].entries()) {
        const y=153-(j+1)*47;
        const mark=color==='coral' ? `<circle cx="36" cy="${y+23}" r="3" fill="var(--sand-ink)"/>` : `<path class="sand-mark" d="M30 ${y+23}q3-5 6 0t6 0"/>`;
        units+=`<rect x="5" y="${y}" width="62" height="46" rx="3" fill="${Study.palette[color]}"/>${mark}`;
      }
      button.innerHTML=`<svg viewBox="-5 -7 82 175" aria-hidden="true">${units}<path class="glass" d="M0 0v144q0 14 14 14h44q14 0 14-14V0M-3 0h78"/></svg>`;
    }
  }
  const clamp = (x,lo,hi) => Math.min(hi,Math.max(lo,x));
  function lookAt(x,y,duration=2000) {
    const rect=mascot.getBoundingClientRect();
    state.tx=clamp((x-(rect.x+rect.width/2))/45,-5.5,5.5);
    state.ty=clamp((y-(rect.y+rect.height/2))/65,-4,5);
    state.until=performance.now()+duration;
  }
  function selectBottle(index) {
    if (state.busy) return;
    const button=$$("[data-bottle]")[index];
    const rect=button.getBoundingClientRect();
    lookAt(rect.x+rect.width/2,rect.y+rect.height/2);
    for (const item of $$("[data-bottle]")) item.classList.toggle('selected',item===button);
    $("#game-status").textContent=`Olhar no frasco ${index+1}.`;
  }
  for(const button of $$("[data-bottle]")) button.addEventListener('click',()=>selectBottle(Number(button.dataset.bottle)));
  function blink() {state.blink=performance.now();}
  $("#blink").addEventListener('click',blink);
  $("#idle").addEventListener('click',()=>{if(state.busy)return;state.until=0;state.tx=0;state.ty=0;$("#game-status").textContent='À vontade. Pequenos olhares e piscadas.';for(const b of $$("[data-bottle]"))b.classList.remove('selected');});
  $("#game-preview").addEventListener('pointermove',event=>{if($("#pointer-look").checked&&!state.busy)lookAt(event.clientX,event.clientY,700);});
  function demonstrate() {
    if(state.busy)return;
    renderBottles(false); selectBottle(0);state.busy=true;state.pourStart=performance.now();
    $("#show-pour").disabled=true;$("#moves").textContent='0 jogadas';$("#game-status").textContent='Da origem até o destino.';
  }
  $("#show-pour").addEventListener('click',demonstrate);
  let last=performance.now();
  function frame(now, schedule=true) {
    const delta=Math.min(50,now-last);last=now;
    if(state.busy) {
      const age=now-state.pourStart;
      const t=clamp((age-350)/1150,0,1);
      if(age>350) {
        const x=54+250*t, y=63-Math.sin(t*Math.PI)*64;
        const rect=board.getBoundingClientRect();
        lookAt(rect.x+x*rect.width/360,rect.y+y*rect.height/235,800);
        let grains='';
        for(let i=0;i<21;i++) {
          const p=clamp(t*1.6-i/34,0,1);
          if(p<=0||p>=1)continue;
          grains+=`<circle cx="${54+250*p+Math.sin(i*2)*1.5}" cy="${63-Math.sin(p*Math.PI)*64}" r="1.6" fill="${Study.palette.coral}"/>`;
        }
        stream.innerHTML=grains;
      }
      if(age>=1750) {
        state.busy=false;stream.innerHTML='';renderBottles(true);$("#moves").textContent='1 jogada';$("#show-pour").disabled=false;$("#game-status").textContent='Um despejo. Um pequeno olhar.';
        for(const b of $$("[data-bottle]"))b.classList.remove('selected');
      }
    } else if(now>state.until) {
      state.tx=$("#auto-motion").checked?Math.sin(now/3100)*2.2:0;
      state.ty=$("#auto-motion").checked?Math.cos(now/4700)*1.2:0;
    }
    if($("#auto-motion").checked&&now>=state.nextBlink) {blink();state.nextBlink=now+4200+Math.sin(now)*700;}
    state.x+=(state.tx-state.x)*(1-Math.exp(-delta/130));state.y+=(state.ty-state.y)*(1-Math.exp(-delta/130));
    const elapsed=now-state.blink;
    let openness=1;
    if(elapsed>=0&&elapsed<220) openness=Math.max(.08,Math.abs(elapsed-110)/110);
    const eyeGroup=$("#eyes");
    if(eyeGroup)eyeGroup.setAttribute('transform',`translate(${state.x.toFixed(3)} ${state.y.toFixed(3)}) translate(0 66.5) scale(1 ${openness.toFixed(3)}) translate(0 -66.5)`);
    if(schedule)requestAnimationFrame(frame);
  }
  setShape('a');renderBottles();requestAnimationFrame(frame);
  window.arenisPreview={state,setShape,setTheme,blink,selectBottle,demonstrate};
  if(new URLSearchParams(location.search).has('selftest')) {
    const checks=[];
    const check=(condition,message)=>{if(!condition)throw new Error(message);checks.push(message);};
    try {
      for(const key of ['a','b','c']){setShape(key);check($("#body").getAttribute('d')===Study.paths[key],`shape-${key}`);}
      setTheme('dark');check(document.body.dataset.theme==='dark','dark-theme');
      setTheme('light');check(document.body.dataset.theme==='light','light-theme');
      $("#soft-fill").checked=false;$("#soft-fill").dispatchEvent(new Event('change'));check(document.body.dataset.fill==='outline','outline-only');
      $("#soft-fill").checked=true;$("#soft-fill").dispatchEvent(new Event('change'));check(document.body.dataset.fill==='soft','soft-fill');
      selectBottle(2);check($$(".bottle.selected").length===1&&state.until>performance.now(),'selection-gaze');
      blink();check(performance.now()-state.blink<100,'manual-blink');
      setShape('a');demonstrate();check(state.busy&&$("#show-pour").disabled,'pour-lock');
      setTimeout(()=>{try{frame(performance.now(),false);check(!state.busy&&$("#moves").textContent==='1 jogada','pour-completed');check(document.documentElement.scrollWidth<=window.innerWidth,'no-horizontal-overflow');$("#self-test").textContent=`PASS ${checks.length} checks`;}catch(e){$("#self-test").textContent='FAIL '+e.message;}},2100);
    }catch(error){$("#self-test").textContent='FAIL '+error.message;}
  }
})();

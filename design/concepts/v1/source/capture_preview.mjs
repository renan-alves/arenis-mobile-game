// Offline rendering checks in a new Chromium process. Never attaches to a user's browser.
import {spawn} from 'node:child_process';
import {existsSync,writeFileSync,mkdtempSync,realpathSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,basename,dirname} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
const root=resolve(dirname(fileURLToPath(import.meta.url)),'..');
const chrome=process.env.CHROME_PATH||['C:/Program Files/Google/Chrome/Application/chrome.exe','C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe'].find(existsSync);
if(!chrome)throw Error('Set CHROME_PATH to a Chromium executable.');
const profile=mkdtempSync(join(tmpdir(),'arenis-design-'));
const child=spawn(chrome,['--headless','--disable-gpu','--disable-extensions','--disable-background-networking','--disable-sync','--no-first-run',`--user-data-dir=${profile}`,'--remote-debugging-pipe'],{stdio:['ignore','ignore','ignore','pipe','pipe'],windowsHide:true});
const closed=new Promise(resolve=>child.once('close',resolve));
let buffer='',sequence=0;const pending=new Map();
child.stdio[4].on('data',chunk=>{buffer+=chunk.toString();let end;while((end=buffer.indexOf('\0'))!==-1){const raw=buffer.slice(0,end);buffer=buffer.slice(end+1);if(!raw)continue;const msg=JSON.parse(raw),item=pending.get(msg.id);if(item){pending.delete(msg.id);clearTimeout(item.timer);msg.error?item.reject(Error(JSON.stringify(msg.error))):item.resolve(msg.result);}}});
function send(method,params={},sessionId){return new Promise((resolve,reject)=>{const id=++sequence,timer=setTimeout(()=>{pending.delete(id);reject(Error(`Timeout: ${method}`));},15000);pending.set(id,{resolve,reject,timer});child.stdio[3].write(JSON.stringify({id,method,params,...(sessionId?{sessionId}:{})})+'\0');});}
const delay=ms=>new Promise(resolve=>setTimeout(resolve,ms));
try{
 const {targetId}=await send('Target.createTarget',{url:'about:blank'});
 const {sessionId}=await send('Target.attachToTarget',{targetId,flatten:true});
 const page=(method,params={})=>send(method,params,sessionId);
 const evaluate=async expression=>{const r=await page('Runtime.evaluate',{expression,awaitPromise:true,returnByValue:true});if(r.exceptionDetails)throw Error(JSON.stringify(r.exceptionDetails));return r.result.value;};
 await page('Page.enable');
 const results=[];
 for(const [name,width,height] of [['wide',1440,1320],['mobile',390,2260]]){
  await page('Emulation.setDeviceMetricsOverride',{width,height,deviceScaleFactor:1,mobile:false});
  await page('Page.navigate',{url:pathToFileURL(join(root,'index.html')).href+'?selftest=1'});
  let result;
  for(let i=0;i<60;i++){await delay(100);result=await evaluate('document.querySelector("#self-test")?.textContent');if(result?.startsWith('PASS')||result?.startsWith('FAIL'))break;}
  if(!result?.startsWith('PASS'))throw Error(`${name}: ${result}`);
  await evaluate('document.fonts.ready.then(()=>{arenisPreview.state.blink=-1000;arenisPreview.state.nextBlink=performance.now()+100000;})');
  await delay(120);
  const metrics=await evaluate('({width:innerWidth,scroll:document.documentElement.scrollWidth,eyes:document.querySelector("#eyes").getBoundingClientRect().toJSON()})');
  if(metrics.width!==width||metrics.scroll>width||metrics.eyes.width<=0||metrics.eyes.height<=0)throw Error('Invalid layout/eyes: '+JSON.stringify(metrics));
  let image=await page('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});
  writeFileSync(join(root,`previews/preview-${name}.png`),Buffer.from(image.data,'base64'));
  if(name==='wide'){
   await evaluate('arenisPreview.setTheme("dark")');await delay(100);
   image=await page('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});
   writeFileSync(join(root,'previews/preview-wide-dark.png'),Buffer.from(image.data,'base64'));
  }
  results.push({name,width,height,result,metrics});
 }
 writeFileSync(join(root,'previews/browser-checks.json'),JSON.stringify(results,null,2)+'\n');
 console.log(JSON.stringify(results,null,2));
}finally{
 try{await send('Browser.close');}catch{}
 await closed;
 const absolute=realpathSync(profile);
 if(dirname(absolute).toLowerCase()===realpathSync(tmpdir()).toLowerCase()&&basename(absolute).startsWith('arenis-design-')){
  try{rmSync(absolute,{recursive:true,force:true,maxRetries:3,retryDelay:100});}catch{console.warn('Temporary browser profile retained:',absolute);}
 }
}

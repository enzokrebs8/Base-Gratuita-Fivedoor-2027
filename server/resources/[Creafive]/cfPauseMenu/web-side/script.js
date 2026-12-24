(() => {
  const app = document.querySelector('#app'), nav = document.querySelector('#navigation'), panel = document.querySelector('#panel');
  const icons = {
    map: '<path d="M3 5l6-2 6 2 6-2v16l-6 2-6-2-6 2zM9 3v16m6-14v16"/>',
    store: '<path d="M4 9h16l-1-6H5zM5 9v11h14V9M9 20v-7h6v7"/>',
    help: '<circle cx="12" cy="12" r="9"/><path d="M9.5 9a2.5 2.5 0 1 1 3.7 2.2c-1 .5-1.2 1-1.2 2M12 17h.01"/>',
    photo: '<path d="M3 7h4l2-3h6l2 3h4v13H3z"/><circle cx="12" cy="13" r="3.5"/>',
    settings: '<circle cx="12" cy="12" r="3"/><path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M19 5l-1.5 1.5m-11 11L5 19"/><circle cx="12" cy="12" r="7"/>'
  };
  const items = [['map','Mapa'],['store','Loja'],['help','Ajuda'],['photo','Photo Studio'],['settings','Configurações']];
  let index=0, data={}, noticeTimer;
  const post = (name, body={}) => fetch(`https://${typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'cfPauseMenu'}/${name}`, {method:'POST',headers:{'Content-Type':'application/json; charset=UTF-8'},body:JSON.stringify(body)}).then(r => r.json());
  const notice = message => {const el=document.querySelector('#notice');el.textContent=message;el.classList.add('visible');clearTimeout(noticeTimer);noticeTimer=setTimeout(()=>el.classList.remove('visible'),3000)};
  function select(i){index=(i+items.length)%items.length;[...nav.children].forEach((el,n)=>{el.classList.toggle('active',n===index);el.setAttribute('aria-current',n===index?'true':'false')})}
  function openLink(key){
    const raw=data.links?.[key];
    if(typeof raw!=='string'||!raw.trim()){notice('Este link ainda não foi configurado pelo servidor.');return}
    try{
      const url=new URL(raw.trim());
      if(!['https:','http:'].includes(url.protocol)||url.username||url.password)throw new Error('invalid URL');
      if(typeof window.invokeNative!=='function')throw new Error('unavailable');
      window.invokeNative('openUrl',url.href);
    }catch{notice('Não foi possível abrir este link. Verifique a configuração.');}
  }
  async function activate(i){select(i);const key=items[index][0];if(key==='settings'){try{const result=await post('action',{action:'settings'});if(!result.ok)notice('Não foi possível abrir as configurações.')}catch{notice('Não foi possível abrir as configurações.')}return}if(key==='store'||key==='help'){openLink(key);return}try{const result=await post('action',{action:key});if(!result.ok)notice(result.message||'Função indisponível.')}catch{notice('Não foi possível executar esta ação.')}}
  items.forEach(([key,label],i)=>{const button=document.createElement('button');button.type='button';button.innerHTML=`<svg viewBox="0 0 24 24" aria-hidden="true">${icons[key]}</svg><span>${label}</span>`;button.addEventListener('mouseenter',()=>select(i));button.addEventListener('click',()=>activate(i));nav.append(button)});
  document.querySelector('#panel-back').addEventListener('click',()=>panel.hidden=true);
  window.addEventListener('message',({data:message})=>{if(message.action==='open'){data=message;document.querySelector('#server').textContent=data.serverName||'FIVEDOOR';panel.hidden=true;app.hidden=false;select(0)}else if(message.action==='close'){app.hidden=true;panel.hidden=true}});
  window.addEventListener('keydown',e=>{if(app.hidden)return;if(e.key==='Escape'||e.key==='Backspace'){e.preventDefault();if(!panel.hidden)panel.hidden=true;else post('close').catch(()=>{});return}if(!panel.hidden)return;if(e.key==='ArrowDown'){e.preventDefault();select(index+1)}else if(e.key==='ArrowUp'){e.preventDefault();select(index-1)}else if(e.key==='Enter'){e.preventDefault();activate(index)}});
})();

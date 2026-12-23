(()=>{
 const root=document.documentElement;
 const key='3tv-appearance';
 const apply=mode=>{root.dataset.appearance=mode;root.style.colorScheme=mode};
 let mode='light';
 try{mode=localStorage.getItem(key)==='dark'?'dark':'light'}catch{}
 apply(mode);
 document.addEventListener('DOMContentLoaded',()=>{
  const btn=document.createElement('button');
  btn.type='button';btn.className='light-switch';
  function paint(){
   const dark=root.dataset.appearance==='dark';
   const title=dark?'Chuyển sang giao diện sáng':'Chuyển sang giao diện tối';
   btn.title=title;btn.setAttribute('aria-label',title);
   btn.innerHTML='<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linejoin="round" stroke-linecap="round">'+(dark?'<circle cx="12" cy="12" r="4"/><path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.4 1.4m11.2 11.2L19 19M5 19l1.4-1.4M17.6 6.4 19 5"/>':'<path d="M20.8 14A9 9 0 0 1 10 3.2 9 9 0 1 0 20.8 14Z"/>')+'</svg>';
   if(footer){
    btn.setAttribute('role','switch');
    btn.setAttribute('aria-checked',String(dark));
    btn.setAttribute('aria-label','Chế độ tối');
    btn.append('Chế độ tối');
   }
  }
  const footer=document.querySelector('#nav-footer'),bar=document.querySelector('.header__content,.reghead');
  if(footer)footer.prepend(btn);else if(bar)bar.insertBefore(btn,bar.lastElementChild);else document.body.append(btn);
  paint();
  function update(value){apply(value);paint();window.dispatchEvent(new Event('appearancechange'))}
  btn.onclick=()=>{const next=root.dataset.appearance==='dark'?'light':'dark';update(next);try{localStorage.setItem(key,next)}catch{}};
  window.addEventListener('storage',e=>{if(e.key===key)update(e.newValue==='dark'?'dark':'light')});
 });
})();

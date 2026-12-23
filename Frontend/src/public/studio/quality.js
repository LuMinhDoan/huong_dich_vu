(()=>{
 const ratings=(window.__tourScores ??= fetch('/studio/ratings.json').then(r=>r.json()).catch(()=>({})));
 const panel=document.createElement('div');
 panel.id='tour-rating-popover';
 panel.hidden=true;
 panel.setAttribute('role','dialog');
 panel.setAttribute('aria-label','Đánh giá tour');
 document.body.append(panel);
 let active=null,frame=0;
 function dismiss(restore=false){
  if(!active)return;
  const previous=active;
  active=null;
  previous.setAttribute('aria-expanded','false');
  panel.hidden=true;
  cancelAnimationFrame(frame);frame=0;
  if(restore && previous.isConnected)previous.focus({preventScroll:true});
 }
 function place(){
  frame=0;
  if(!active)return;
  const r=active.getBoundingClientRect();
  if(!active.isConnected||!r.width||r.bottom<0||r.top>innerHeight)return dismiss();
  const w=panel.offsetWidth,h=panel.offsetHeight;
  const x=Math.max(10,Math.min(r.left,document.documentElement.clientWidth-w-10));
  const up=innerHeight-r.bottom<h+18&&r.top>innerHeight-r.bottom;
  const y=Math.max(10,Math.min(up?r.top-h-8:r.bottom+8,innerHeight-h-10));
  panel.style.left=x+'px';panel.style.top=y+'px';
  panel.style.transformOrigin=up?'bottom center':'top center';
 }
 function queue(){if(active&&!frame)frame=requestAnimationFrame(place)}
 window.addEventListener('resize',queue);
 document.addEventListener('scroll',queue,{capture:true,passive:true});
 function outside(e){if(active&&!panel.contains(e.target)&&!active.contains(e.target))dismiss()}
 document.addEventListener('click',outside,true);
 document.addEventListener('focusin',outside);
 document.addEventListener('keydown',e=>{
  if(active&&e.key==='Escape'){e.preventDefault();dismiss(true)}
 });
 function build(el,counts){
  const n=counts.reduce((a,b)=>a+b,0);
  if(!n){el.textContent='Chưa có điểm';return}
  const avg=counts.reduce((s,v,i)=>s+v*(i+1),0)/n;
  const score=avg.toLocaleString('vi-VN',{minimumFractionDigits:1,maximumFractionDigits:1});
  const stars='<span class="stars-fill" style="--pct:'+avg*20+'%" aria-hidden="true">★★★★★</span>';
  el.innerHTML='<button class="quality-trigger" type="button" aria-haspopup="dialog" aria-expanded="false" aria-controls="tour-rating-popover">'+stars+'<strong>'+score+'/5</strong><span>Điểm tham khảo</span></button>';
  const btn=el.firstElementChild;
  btn.onclick=event=>{
   event.stopPropagation();
   const same=active===btn;
   dismiss();
   if(same)return;
   active=btn;
   btn.setAttribute('aria-expanded','true');
   const tag=avg>=4.8?'Xuất sắc':avg>=4.5?'Rất tốt':avg>=4?'Tốt':avg>=3?'Khá':'Trung bình';
   panel.innerHTML='<div class="rt-head"><strong>Đánh giá tour</strong><button type="button" aria-label="Đóng">×</button></div>'+
     '<div class="rt-score"><b>'+score+'<small>/5</small></b><div>'+stars+'<div>Điểm tham khảo</div></div><em>'+tag+'</em></div>'+
     [5,4,3,2,1].map(i=>{
       const value=counts[i-1],p=value*100/n;
       const percent=p.toLocaleString('vi-VN',{maximumFractionDigits:1})+'%';
       return '<div class="rt-row" aria-label="'+i+' sao, '+percent+'"><span>'+i+' <i>★</i></span><div class="rt-track"><div style="width:'+p+'%"></div></div><b>'+value+'</b><span class="rt-pct">'+percent+'</span></div>';
     }).join('');
   const closeBtn=panel.querySelector('button');
   closeBtn.onclick=()=>dismiss(true);
   panel.hidden=false;panel.scrollTop=0;place();
   if(event.detail===0&&active)closeBtn.focus({preventScroll:true});
  };
 }
 async function enhance(cards){
  const data=await ratings;
  cards.forEach(card=>{
   if(!card.isConnected)return;
   if(card.querySelector('.quality'))return;
   const target=card.querySelector('.tour-list__item-heading,h1');
   const href=card.querySelector('a[href*="/detail/"]')?.getAttribute('href')||location.pathname;
   const id=href.split('/').pop(),counts=data[id]||[0,0,0,0,0];
   const el=document.createElement(counts.some(Boolean)?'div':'span');
   el.className='quality';build(el,counts);target?.after(el);
  });
 }
 const list=document.querySelector('.tour-list__item-container');
 if(list){
  const cache=new Map();
  let active;
  function close(){
   if(!active)return;
   active.querySelector('.quick-info').hidden=true;
   const button=active.querySelector('.quick-tour');
   button.setAttribute('aria-label','Xem nhanh');
   button.setAttribute('aria-expanded','false');
   active=null;
  }
  async function show(card){
   close();
   if(!card.isConnected)return;
   active=card;
   const box=card.querySelector('.quick-info'),button=card.querySelector('.quick-tour');
   const id=card.querySelector('.tour-list__item-btn-detail').pathname.split('/').pop();
   button.setAttribute('aria-expanded','true');
   button.setAttribute('aria-label','Đóng xem nhanh');
   box.hidden=false;
   box.textContent='Đang tải thông tin…';
   if(!cache.has(id)){
    cache.set(id,fetch('/api/v1/tours/'+id).then(r=>r.json()).then(r=>r.data?.tourDetail)
     .catch(()=>{cache.delete(id);return null}));
   }
   const details=await cache.get(id);
   if(active!==card)return;
   box.replaceChildren();
   function line(label,value){
    if(!value)return;
    const row=document.createElement('div'),title=document.createElement('strong');
    title.textContent=label;
    row.append(title,value);
    box.append(row);
   }
   line('Tham quan',details?.sight_seeing || card.querySelector('h5').textContent.trim());
   line('Ẩm thực',details?.cuisine);
   line('Phù hợp',details?.suitable_people);
   line('Khởi hành',box.dataset.date.split('-').reverse().join('/'));
  }
  const desktop=window.matchMedia('(hover:hover) and (pointer:fine)');
  desktop.addEventListener?.('change',close);
  document.addEventListener('click',e=>{
   const btn=e.target.closest('.quick-tour');
   if(btn && !desktop.matches){
    const card=btn.closest('.tour-list__item');
    if(card===active)close();else show(card);
   }else if(!active?.contains(e.target))close();
  });
  document.addEventListener('keydown',e=>{if(e.key==='Escape')close()});
  list.addEventListener('focusout',e=>{if(active?.contains(e.target)&&!active.contains(e.relatedTarget))close()});
 }
 if(list)new MutationObserver(records=>{
  if(active&&!active.isConnected)dismiss();
  const added=[];
  for(const {addedNodes} of records)for(const node of addedNodes){
   if(node.nodeType===1 && node.matches('.tour-list__item'))added.push(node);
  }
  if(added.length)enhance(added);
 }).observe(list,{childList:true});
 enhance(document.querySelectorAll('.tour-list__item,.tour-header'));
})();

(()=>{
 const key='3tv:trips:'+(sessionStorage.getItem('userID')||'guest');
 const labels={saved:'Yêu thích',recent:'Đã xem',compare:'So sánh'};
 const paths={saved:'M12 21 3 12C-3 4 7 0 12 6 17 0 27 4 21 12Z',recent:'M3 12a9 9 0 1 0 3-7L3 8M3 3v5h5m4-1v5l3 2',compare:'M12 3v18M7 21h10M3 6h18M5 6l-4 9h8L5 6m14 0-4 9h8l-4-9M1 15q4 5 8 0m6 0q4 5 8 0',close:'M5 5l14 14M5 19 19 5'};
 const icon=name=>'<svg viewBox="0 0 24 24" aria-hidden="true"><path d="'+paths[name]+'"/></svg>';
 function read(){
  let value;
  try{value=JSON.parse(localStorage.getItem(key))}catch{}
  const result={};
  for(const type in labels)result[type]=Array.isArray(value?.[type])?value[type].filter(id=>typeof id==='string'):[];
  return result;
 }
 let groups=read();
 function save(){
  try{localStorage.setItem(key,JSON.stringify(groups));return true}catch{return false}
 }
 const list=document.querySelector('.tour-list__item-container');
 if(!list){
  const id=decodeURIComponent(location.pathname.split('/').pop());
  if(!id)return;
  const heart=document.getElementById('save-trip');
  function paint(){
   const saved=groups.saved.includes(id);
   heart.setAttribute('aria-pressed',String(saved));
   heart.querySelector('span').textContent=saved?'Đã lưu':'Lưu tour';
  }
  paint();
  heart.onclick=()=>{
   groups=read();
   groups.saved=groups.saved.includes(id)?groups.saved.filter(x=>x!==id):[id,...groups.saved];
   if(save())paint();else heart.querySelector('span').textContent='Không thể lưu';
  };
  window.addEventListener('storage',e=>{if(e.key===key){groups=read();paint()}});
  document.addEventListener('tourview',()=>{
   groups=read();
   groups.recent=[id,...groups.recent.filter(x=>x!==id)].slice(0,12);
   save();
  },{once:true});
  return;
 }
 const el=(tag,cls,text)=>{
  const node=document.createElement(tag);
  if(cls)node.className=cls;
  if(text!=null)node.textContent=text;
  return node;
 };
 function button(cls,name,label,visible=false){
  const b=el('button',cls);
  b.type='button';b.innerHTML=icon(name);b.setAttribute('aria-label',label);b.title=label;
  if(visible)b.append(label);
  return b;
 }
 const catalog=new Map(),tools=el('div','trip-tools'),modal=el('dialog','trip-modal'),notice=el('div','trip-toast');
 const heading=document.querySelector('.tour-list__heading'),picks=el('aside','trip-picks');
 heading.querySelector('.tour-list__text').after(tools);
 document.querySelector('.tour-filter').after(picks);
 notice.setAttribute('role','status');
 modal.setAttribute('aria-labelledby','collection-title');
 document.body.append(modal,notice);
 let mode,timer,revision=0,ratings={};
 function toast(message){
  clearTimeout(timer);notice.textContent=message;timer=setTimeout(()=>notice.textContent='',2500);
 }
 for(const type in labels){
  const b=button('',type,labels[type],true);
  b.dataset.type=type;b.append(el('b'));b.onclick=()=>open(type);tools.append(b);
 }
 function update(selected){
  for(const b of tools.children){
   const count=groups[b.dataset.type].length;
   b.querySelector('b').textContent=count;
   b.querySelector('b').hidden=!count;
   b.setAttribute('aria-label',labels[b.dataset.type]+' ('+count+')');
  }
  for(const b of selected || list.querySelectorAll('[data-group]')){
   const {group,id}=b.dataset;
   const on=groups[group].includes(id);
   b.setAttribute('aria-pressed',String(on));
   if(group==='compare'){
    const text=b.querySelector('span'),caption=on?'Đã chọn':'So sánh';
    if(text.textContent!==caption)text.textContent=caption;
   }
   const label=group==='saved'?(on?'Bỏ yêu thích':'Yêu thích'):(on?'Bỏ so sánh':'So sánh');
   if(group!=='compare')b.title=label;
   b.setAttribute('aria-label',label+' · '+catalog.get(id)?.name);
  }
 }
 function change(type,id){
  const ids=groups[type],index=ids.indexOf(id);
  if(index>=0)ids.splice(index,1);
  else if(type==='compare'&&ids.length>=3){update();open('compare');return}
  else ids.push(id);
  if(!save())toast('Trình duyệt không thể lưu danh sách này.');
  else if(type==='compare'&&!modal.open){
   toast('Đã chọn '+ids.length+'/3 tour');
   if(ids.length>1){
    const action=el('button','','So sánh ngay');
    action.type='button';
    action.onclick=()=>open('compare');
    notice.append(action);
   }
  }
  update();
  if(modal.open)open(mode);
 }
 function link(tour){
  const a=el('a','',tour.name);a.href='/detail/'+encodeURIComponent(tour.id);return a;
 }
 function picture(tour){
  const img=el('img');img.alt='';img.loading='lazy';
  img.onerror=()=>{img.onerror=null;img.src='/studio/bay.svg'};
  img.src=window.TourPhotos?.cover(tour.id)||tour.image||'/studio/bay.svg';return img;
 }
 function score(t){
  const counts=ratings[t.id]||[],n=counts.reduce((a,b)=>a+b,0);
  return {n,avg:n?counts.reduce((a,b,i)=>a+b*(i+1),0)/n:0};
 }
 const ratingText=t=>{const {avg,n}=score(t);return n?'★ '+avg.toFixed(1).replace('.',',')+'/5 · Điểm tham khảo':'Chưa có điểm'};
 const money=t=>t.price!=null?Number(t.price).toLocaleString('vi-VN')+' ₫':'—';
 let topKey;
 function featured(){
  const top=Array.from(catalog.values()).filter(t=>score(t).n).sort((a,b)=>score(b).avg-score(a).avg||score(b).n-score(a).n).slice(0,3);
  const fingerprint=JSON.stringify(top.map(t=>[t.id,t.name,t.image,score(t).avg]));
  if(fingerprint===topKey)return;
  topKey=fingerprint;
  picks.replaceChildren();
  picks.hidden=!top.length;
  if(!top.length)return;
  /* 3TV ocean ranking */
  const heading=el('h3'),cup=el('i','rank-cup');
  cup.innerHTML='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M6 3h12v6a6 6 0 0 1-12 0ZM6 5H2v2a5 5 0 0 0 5 5m11-7h4v2a5 5 0 0 1-5 5M12 15v5m-5 1h10"/></svg>';
  heading.append(cup,'Tour được đánh giá cao');
  picks.append(heading);
  for(const [index,t] of top.entries()){
   const a=link(t),thumb=el('div','rank-thumb'),photo=el('div','rank-photo');
   const medal=el('b','rank-medal',index+1),text=el('div','rank-copy');
   const {avg,n}=score(t),scoreText=avg.toFixed(1).replace('.',',');
   const meta=el('small'),star=el('i','rank-star','★'),arrow=el('i','rank-arrow');
   a.dataset.rank=String(index+1);
   a.setAttribute('aria-label','Hạng '+(index+1)+', '+t.name+', '+scoreText+' sao, điểm tham khảo');
   arrow.innerHTML='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M5 19 19 5M6 5h13v13"/></svg>';
   photo.append(picture(t));thumb.append(photo,medal);
   meta.append(star,el('b','',scoreText),el('span','rank-count','Tham khảo'));
   text.append(el('span','rank-name',t.name),meta);
   a.replaceChildren(thumb,text,arrow);picks.append(a);
  }
 }
 (window.__tourScores ??= fetch('/studio/ratings.json').then(r=>r.json()).catch(()=>({}))).then(data=>{ratings=data;featured()}).catch(()=>{picks.hidden=true});
 list.addEventListener('tourresults',e=>{
  const controls=[];
  const offset=list.children.length-e.detail.length;
  e.detail.forEach((t,i)=>{
   const id=t.tourId,card=list.children[offset+i];
   catalog.set(id,{id,name:t.name,image:t.tourImageLink,price:t.tourPrice,from:t.tourDeparturePoint,to:t.tourDestination,vehicle:t.transport?.name,category:t.tourType?.tourTypeName,dates:t.calendar.map(c=>c.calendarStartDate.slice(0,10)).sort()});
   const heart=button('trip-heart','saved','Yêu thích');
   heart.dataset.group='saved';heart.dataset.id=id;heart.onclick=()=>change('saved',id);
   card.querySelector('.tour-list__item--top').prepend(heart);
   const compare=el('button','trip-compare');
   compare.type='button';
   compare.dataset.group='compare';
   compare.dataset.id=id;
   compare.innerHTML='<svg class="compare-indicator" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 7h16l-4-4m4 4-4 4"/><path d="M20 17H4l4-4m-4 4 4 4"/><path d="m5 12 4 4L19 6"/></svg><span>So sánh</span>';
   compare.onclick=()=>change('compare',id);
   controls.push(heart,compare);
   card.querySelector('.--calendar').append(compare);
  });
  update(controls);featured();
  if(modal.open && mode==='compare')open(mode);
 });
 async function lookup(id){
  if(catalog.has(id))return catalog.get(id);
  try{
   const r=await fetch('/api/v1/tours/'+encodeURIComponent(id)),t=(await r.json()).data;
   if(t)return {id,name:t.name,image:t.image,price:t.price,from:t.departure_point,vehicle:t.tourDetail?.transport,dates:(t.tourCalendars||[]).map(c=>c.start_date.slice(0,10)).sort()};
  }catch{}
  return {id,name:'Chưa tải được tour '+id};
 }
 function tourPicker(section,tours,remove){
  const count=tours.length;
  const bar=el('div','compare-bar');
  bar.append(el('span','',count===0?'Chọn 2 hoặc 3 tour để xem bảng so sánh.':
   count===1?'Chọn thêm 1 tour để so sánh.':count===2?'Đang so sánh 2 tour.':'Đã đủ 3 tour. Bỏ chọn để thay tour khác.'));
  section.append(bar);
  if(count===3)return;
  if(count===1){
   const t=tours[0],row=el('div','saved-row chosen-tour');
   row.append(picture(t),link(t),remove(t));section.append(row);
  }
  const panel=el('div','compare-picker'),search=el('input'),results=el('div','compare-results');
  search.type='search';search.placeholder='Tìm tên tour, mã tour hoặc điểm đến';
  search.setAttribute('aria-label',search.placeholder);
  const normalize=s=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replaceAll('đ','d').trim();
  const options=Array.from(catalog.values()).filter(t=>!groups.compare.includes(t.id));
  function filter(){
   const term=normalize(search.value);
   results.replaceChildren();
   for(const t of options){
    if(!normalize([t.name,t.id,t.to].join(' ')).includes(term))continue;
    const add=el('button','compare-option'),info=el('span','',t.name);
    info.append(el('small','',t.id+' · '+money(t)));
    add.type='button';add.append(picture(t),info,el('strong','','+ Chọn'));
    add.onclick=()=>change('compare',t.id);
    results.append(add);
   }
   if(!results.childElementCount)results.append(el('p','',term?'Không tìm thấy tour. Thử tên hoặc mã khác.':'Không còn tour phù hợp. Hãy mở rộng bộ lọc trên trang chủ.'));
   results.scrollTop=0;
  }
  search.oninput=filter;
  panel.append(search,results);section.append(panel);
  if(count===2){
   panel.hidden=true;
   const toggle=el('button','add-third','+ Thêm tour');
   toggle.type='button';toggle.setAttribute('aria-expanded','false');
   toggle.onclick=()=>{
    panel.hidden=!panel.hidden;
    toggle.setAttribute('aria-expanded',String(!panel.hidden));
    toggle.textContent=panel.hidden?'+ Thêm tour':'Thu gọn';
    if(!panel.hidden){filter();search.focus()}
   };
   bar.append(toggle);
  }else filter();
 }
 async function open(type){
  notice.replaceChildren();
  const ticket=++revision;mode=type;
  const header=el('header'),title=el('h2','',labels[type]),close=button('','close','Đóng');
  close.onclick=()=>modal.close();title.id='collection-title';header.append(title,close);
  const section=el('section');modal.replaceChildren(header,section);
  if(!modal.open)modal.showModal();
  modal.scrollTop=0;
  if(type!=='compare'&&!groups[type].length){
   section.append(el('p','',type==='saved'?'Bấm trái tim trên thẻ tour để lưu vào đây.':'Các tour bạn mở xem chi tiết sẽ xuất hiện ở đây.'));return;
  }
  section.textContent='Đang tải…';
  const tours=await Promise.all(groups[type].map(lookup));
  if(ticket!==revision)return;
  section.replaceChildren();
  function remove(t){
   const b=button('remove','close','Bỏ '+t.name);b.onclick=()=>change(type,t.id);return b;
  }
  if(type!=='compare'){
   for(const t of tours){
    const row=el('div','saved-row'),a=link(t);
    a.append(el('small','',money(t)));row.append(picture(t),a,remove(t));section.append(row);
   }
   return;
  }
  title.textContent='So sánh tour ('+tours.length+'/3)';
  tourPicker(section,tours,remove);
  if(tours.length<2)return;
  const wrap=el('div','scroll-table'),table=el('table');
  for(const [label,render] of [
   ['Tour',t=>{const a=link(t),box=el('div','compare-title');a.prepend(picture(t));box.append(a,remove(t));return box}],
   ['Giá từ',money],['Khởi hành từ',t=>t.from],['Điểm đến',t=>t.to],['Phương tiện',t=>t.vehicle],['Dòng tour',t=>t.category],
   ['Ngày đi',t=>t.dates?.map(d=>d.split('-').reverse().join('/')).join(', ')],
   ['Đánh giá',ratingText]
  ]){
   const row=table.insertRow();row.append(el('th','',label));
   for(const t of tours)row.insertCell().append(render(t)||'—');
  }
  wrap.append(table);section.append(wrap);
 }
 modal.addEventListener('click',e=>{if(e.target===modal)modal.close()});
 function sync(){groups=read();update();if(modal.open)open(mode)}
 window.addEventListener('storage',e=>{if(e.key===key)sync()});
 window.addEventListener('pageshow',e=>{if(e.persisted)sync()});
 function openShortcut(){
  const type=location.hash.slice(1);
  if(!Object.hasOwn(labels,type))return;
  history.replaceState(history.state,'',location.pathname+location.search);
  open(type);
 }
 window.addEventListener('hashchange',openShortcut);
 openShortcut();
 update();
})();

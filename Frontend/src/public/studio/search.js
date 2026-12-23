const pick = selector => document.querySelector(selector);
for(const [slot,selector,title] of [['from','.departure-point','Khởi hành từ'],['to','.destination','Điểm đến'],['when','.tour-filter__input-date','Ngày khởi hành từ']]){
 const field=pick(selector).closest('.tour-filter__box-input'),label=field.previousElementSibling;
 label.textContent=title;
 const host=pick('#'+slot);
 host.append(label,field);
 if(slot!=='when'){
  field.setAttribute('aria-label',title);
  host.onclick=e=>{if(!field.contains(e.target)){e.stopPropagation();field.click()}};
 }
}
pick('.tour-filter__input-date').setAttribute('aria-label','Ngày khởi hành từ');
const submitFilter=pick('.tour-filter__submit');
pick('#searchTour').onclick=()=>{submitFilter.click();pick('#trips').scrollIntoView({block:'start'})};
pick('.tour-list__box-option').addEventListener('click',e=>{if(e.target.closest('a')){e.preventDefault();queueMicrotask(()=>submitFilter.click())}});

document.querySelectorAll('.tour-filter__option,.province,.tour-list__sort-box').forEach(el=>{
 el.tabIndex=0;el.setAttribute('role','button');
 el.addEventListener('keydown',e=>{if(e.target===el&&['Enter',' '].includes(e.key)){e.preventDefault();el.click()}});
});
const filterHeading=pick('.tour-filter__heading');
filterHeading.tabIndex=0;
filterHeading.setAttribute('aria-expanded','false');
filterHeading.onclick=e=>{if(!e.target.closest('a'))filterHeading.setAttribute('aria-expanded',filterHeading.getAttribute('aria-expanded')!=='true')};
filterHeading.onkeydown=e=>{if(e.target===filterHeading&&['Enter',' '].includes(e.key)){e.preventDefault();filterHeading.click()}};
const dateField=pick('.tour-filter__input-date');

(()=>{
 const when=pick('#when');
 const trigger=document.createElement('button');
 trigger.type='button';
 trigger.className='date-trigger';
 trigger.setAttribute('aria-haspopup','dialog');
 dateField.hidden=true;
 dateField.after(trigger);
 const picker=document.createElement('dialog');
 picker.className='date-picker';
 picker.setAttribute('aria-label','Chọn ngày khởi hành sớm nhất');
 picker.innerHTML=`<header><strong>Ngày khởi hành từ</strong><button type="button" aria-label="Đóng" data-close>×</button></header>
 <div class="date-shortcuts"><button>Hôm nay</button><button>Ngày mai</button></div>
 <div class="date-month"><button aria-label="Tháng trước">‹</button><strong aria-live="polite"></strong><button aria-label="Tháng sau">›</button></div>
 <div class="date-week"><span>T2</span><span>T3</span><span>T4</span><span>T5</span><span>T6</span><span>T7</span><span>CN</span></div>
 <div class="date-days"></div>`;
 document.body.append(picker);
 const days=picker.querySelector('.date-days');
 const [prev,next]=picker.querySelectorAll('.date-month button');
 const [now,tomorrow]=picker.querySelectorAll('.date-shortcuts button');
 const today=()=>new Date().toLocaleDateString('sv-SE',{timeZone:'Asia/Ho_Chi_Minh'});
 const iso=d=>d.toISOString().slice(0,10);
 const asDate=key=>new Date(key+'T00:00:00Z');
 const pretty=key=>['Chủ nhật','Thứ Hai','Thứ Ba','Thứ Tư','Thứ Năm','Thứ Sáu','Thứ Bảy'][asDate(key).getUTCDay()]+', '+key.split('-').reverse().join('/');
 let cursor;
 function sync(){
  dateField.min=today();
  if(!dateField.value||dateField.value<dateField.min)dateField.value=dateField.min;
  const text=pretty(dateField.value);
  trigger.textContent=text;
  trigger.setAttribute('aria-label','Ngày khởi hành từ '+text);
 }
 function choose(key){
  if(key<today()){sync();draw();return}
  dateField.value=key;
  dateField.dispatchEvent(new Event('input',{bubbles:true}));
  dateField.dispatchEvent(new Event('change',{bubbles:true}));
  picker.close();
 }
 function draw(){
  const first=new Date(Date.UTC(2000,cursor,1));
  const year=first.getUTCFullYear(),month=first.getUTCMonth();
  const offset=(first.getUTCDay()+6)%7;
  const min=today();
  prev.disabled=iso(first).slice(0,7)<=min.slice(0,7);
  picker.querySelector('.date-month strong').textContent='Tháng '+(month+1)+' / '+year;
  days.replaceChildren();
  for(let i=0;i<42;i++){
   const date=new Date(Date.UTC(year,month,1+i-offset));
   const key=iso(date),btn=document.createElement('button');
   btn.textContent=date.getUTCDate();
   btn.disabled=key<min||date.getUTCMonth()!==month;
   btn.setAttribute('aria-label',pretty(key));
   btn.setAttribute('aria-pressed',String(key===dateField.value));
   if(key===min)btn.setAttribute('aria-current','date');
   if(date.getUTCMonth()!==month)btn.className='out-month';
   btn.onclick=()=>choose(key);
   days.append(btn);
  }
 }
 sync();
 dateField.addEventListener('input',sync);
 trigger.onclick=()=>{
  sync();
  const date=asDate(dateField.value);
  cursor=(date.getUTCFullYear()-2000)*12+date.getUTCMonth();
  draw();picker.showModal();
  days.querySelector('[aria-pressed=true]')?.focus({preventScroll:true});
 };
 when.onclick=e=>{if(!trigger.contains(e.target))trigger.click()};
 now.onclick=()=>choose(today());
 tomorrow.onclick=()=>choose(iso(new Date(asDate(today()).getTime()+86400000)));
 prev.onclick=()=>{cursor--;draw()};
 next.onclick=()=>{cursor++;draw()};
 picker.querySelector('[data-close]').onclick=()=>picker.close();
 picker.onclick=e=>{
  const r=picker.getBoundingClientRect();
  if(e.target===picker&&(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom))picker.close();
 };
 document.addEventListener('keydown',e=>{
  if(e.key==='Escape')document.querySelectorAll('.tour-filter__option-box.active,.tour-list__box-option.active').forEach(menu=>menu.classList.remove('active'));
 });
})();
const pick = selector => document.querySelector(selector);
const bar = pick('.header__content');
const logo = pick('.header__logo a');
logo.innerHTML = '<svg width="42" height="40" viewBox="0 0 48 44" fill="currentColor"><path d="M2 29 43 4 30 39l-8-12 13-15-17 13Z"/><path d="M3 35q8-5 15 0t15 0 12-2" fill="none" stroke="currentColor" stroke-width="3.5" stroke-linecap="round"/></svg>3TV Tour';
logo.setAttribute('aria-label','3TV Tour · Trang chủ');
const nav=document.createElement('nav');
nav.innerHTML='<button data-mode="sea">A · Biển xanh</button><button data-mode="winter">B · Giáng sinh</button>';
nav.setAttribute('aria-label','Chọn giao diện');
bar.insertBefore(nav,bar.children[1]);
function theme(mode){
 document.body.dataset.mode=mode;
 nav.querySelectorAll('button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.mode===mode));
 try{sessionStorage.setItem('tourStyle',mode)}catch{}
}
let initialMode='sea';
try{initialMode=sessionStorage.getItem('tourStyle')||'sea'}catch{}
theme(location.hash==='#winter'?'winter':location.hash==='#sea'?'sea':initialMode);
nav.onclick=e=>{if(e.target.dataset.mode){theme(e.target.dataset.mode);try{history.replaceState(null,'','#'+e.target.dataset.mode)}catch{}}};
const snow=pick('.snow');
for(let i=0;i<34;i++){
 const dot=document.createElement('b');
 dot.style.cssText='left:'+((i*37)%100)+'%;animation-delay:-'+(i*.83)+'s;animation-duration:'+(7+i%7)+'s;width:'+(2+i%4)+'px';
 snow.append(dot)
}
for(const [slot,selector,title] of [['from','.departure-point','Khởi hành từ'],['to','.destination','Điểm đến'],['when','.tour-filter__input-date','Ngày đi từ']]){
 const field=pick(selector).closest('.tour-filter__box-input'),label=field.previousElementSibling;
 label.textContent=title;
 pick('#'+slot).append(label,field);
}
pick('.tour-filter__input-date').setAttribute('aria-label','Ngày đi từ');
const submitFilter=pick('.tour-filter__submit');
pick('#searchTour').onclick=()=>{submitFilter.click();pick('#trips').scrollIntoView({block:'start'})};
pick('.tour-list__box-option').addEventListener('click',e=>{if(e.target.closest('a')){e.preventDefault();queueMicrotask(()=>submitFilter.click())}});
document.addEventListener('error',e=>{
 if(e.target.matches?.('.tour-img')) e.target.hidden=true;
},true);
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
const formattedDate=document.createElement('span');
formattedDate.className='read-date';
dateField.after(formattedDate);
function displayDate(){
 formattedDate.textContent=dateField.value.split('-').reverse().join('/');
 dateField.parentElement.classList.toggle('formatted',!!dateField.value);
}
dateField.addEventListener('input',displayDate);
new MutationObserver(displayDate).observe(dateField,{attributes:true,attributeFilter:['min']});
window.addEventListener('load',()=>setTimeout(displayDate,200));

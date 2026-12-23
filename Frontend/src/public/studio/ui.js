(()=>{
 const body=document.body;
 const keyboard=(el,action=()=>el.click())=>{
  el.tabIndex=0;el.setAttribute('role','button');
  el.addEventListener('keydown',e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();action()}});
 };
 document.querySelectorAll('.toggle-password').forEach(el=>{keyboard(el);el.setAttribute('aria-label','Hiện hoặc ẩn mật khẩu')});
 document.querySelectorAll('.member-box__button-left,.member-box__button-right').forEach(el=>{
  keyboard(el);el.setAttribute('aria-label',(el.classList.contains('member-box__button-left')?'Giảm ':'Tăng ')+el.closest('.member-box__item').querySelector('.member-box__item-heading').textContent.trim());
 });
 if(body.classList.contains('staff')){
 const path=location.pathname.toLowerCase();
 document.querySelectorAll('.nav__link').forEach(el=>{
   keyboard(el);
   if(path.startsWith(el.dataset.link)||path.startsWith('/calendar/')&&el.dataset.link==='/tour'){el.classList.add('checked');el.setAttribute('aria-current','page')}
 });
 const toggle=document.createElement('button');
 toggle.className='nav-toggle';toggle.type='button';toggle.textContent='☰  Danh mục';toggle.setAttribute('aria-controls','nav-content');toggle.setAttribute('aria-expanded','false');
 document.querySelector('#nav-header')?.append(toggle);
 toggle.onclick=()=>toggle.setAttribute('aria-expanded',body.classList.toggle('menu-open'));
 document.addEventListener('keydown',e=>{if(e.key==='Escape'&&body.classList.contains('menu-open'))toggle.click()});
 }
 function fallback(img){
 if(!img.matches('.tour-img,.img-main img,.image-tour,.staff [class*="table--data"] img,.list-tour-data img'))return;
 if(img.dataset.fallback)return;
 img.dataset.fallback='true';img.hidden=false;
 const label=img.closest('.tour-list__item,.voucher__admin--table--rows,.infor-tour-data,.infor-detail-tour')?.textContent||document.querySelector('.tour-header h1')?.textContent||img.alt;
 const file=/Thái Lan|Campuchia|Nhật Bản/.test(label)?'temple':/Phan Thiết|Phú Quốc/.test(label)?'dunes':'bay';
 img.src=new URL(file+'.svg',document.querySelector('script[src$="studio/ui.js"]').src).href;img.alt='Phong cảnh điểm đến';
 }
 document.addEventListener('error',e=>{if(e.target instanceof HTMLImageElement)fallback(e.target)},true);
 document.images&&Array.from(document.images).filter(i=>i.complete&&!i.naturalWidth&&i.getAttribute('src')).forEach(fallback);
})();
(()=>{
 const save=document.querySelector('.button-save-info');
 if(save)save.onkeydown=e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();save.click()}};
 if(!document.body.classList.contains('staff'))return;
 let pending=false;
 const schedule=()=>{if(pending)return;pending=true;requestAnimationFrame(()=>{pending=false;layout()})};
 const layout=()=>{
   document.querySelectorAll('[class$="__admin--table--header"],.table-header,.infor-tour-header,.infor-member-header').forEach(header=>{
     const labels=Array.from(header.children,c=>c.textContent.trim()||'Chọn');
     const list=header.parentElement;
     list.classList.add('compact-list');
     list.querySelectorAll('[class*="__admin--table--row"],.table-row,.infor-tour-data,.infor-member-data').forEach(row=>{
       if(row.children.length!==labels.length)return;
       row.classList.add('compact-row');
       Array.from(row.children).forEach((cell,i)=>{if(cell.dataset.caption!==labels[i])cell.dataset.caption=labels[i]});
       const radio=row.querySelector('input[type=radio]');
       if(radio)radio.setAttribute('aria-label','Chọn '+row.children[1].textContent.trim());
     });
   });
 };
 layout();
 document.querySelectorAll('[class$="__admin--table--body"],.table-row-data,.order-detail-infor').forEach(el=>new MutationObserver(schedule).observe(el,{childList:true}));
})();


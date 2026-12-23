const $=id=>document.getElementById(id);
const tourId=decodeURIComponent(location.pathname.split('/').pop());
const dates=$('tourDate'), calendar=$('tour-info'),order=document.querySelector('.order-tour');
const photo=document.querySelector('.img-main img');
const dayKey=d=>d.toLocaleDateString('sv-SE',{timeZone:'Asia/Ho_Chi_Minh'});
const today=dayKey(new Date());
let cursor,firstMonth;
const pad=n=>String(n).padStart(2,'0');
function monthLabel(index){
 const d=new Date(Math.floor(index/12),index%12,1);
 return pad(d.getMonth()+1)+'/'+d.getFullYear();
}
function showMonth(index){
 cursor=index;
 if(firstMonth==null||index<firstMonth||index>=firstMonth+5){
  firstMonth=index;
  $('monthList').replaceChildren();
  for(let n=index;n<index+5;n++){
   const li=document.createElement('li'),button=document.createElement('button');
   button.textContent=monthLabel(n);
   button.onclick=()=>showMonth(n);
   li.append(button);$('monthList').append(li);
  }
 }
 Array.from($('monthList').children).forEach((li,i)=>{
  li.classList.toggle('active',firstMonth+i===index);
  li.firstChild.setAttribute('aria-pressed',String(firstMonth+i===index));
 });
 $('monthName').textContent='Tháng '+monthLabel(index);
 const year=Math.floor(index/12),month=index%12;
 const offset=(new Date(year,month,1).getDay()+6)%7;
 const days=document.createDocumentFragment();
 for(let i=0;i<42;i++){
  const date=new Date(year,month,i-offset+1);
  const key=year+'-'+pad(month+1)+'-'+pad(date.getDate());
  const inMonth=date.getMonth()===month;
  const option=inMonth&&Array.from(dates.options).find(o=>o.dataset.day===key);
  const cell=document.createElement(option?'button':'span');
  cell.textContent=date.getDate();
  cell.className=inMonth?'day':'adjacent';
  if(!inMonth)cell.setAttribute('aria-hidden','true');
  if(inMonth&&key===today)cell.setAttribute('aria-current','date');
  if(option){
   cell.classList.add('departure-day');
   cell.setAttribute('aria-label','Chọn ngày '+option.textContent);
   cell.setAttribute('aria-pressed',String(option.selected));
   cell.onclick=()=>{
    dates.value=option.value;
    dates.dispatchEvent(new Event('change',{bubbles:true}));
    calendar.close();
   };
  }
  days.append(cell);
 }
 $('calendarDays').replaceChildren(days);
}
function followSelection(){
 const option=dates.selectedOptions[0];
 if(!option)return;
 $('tourSlot').textContent=option.dataset.slot+' ghế';
 const [year,month]=option.dataset.day.split('-').map(Number);
 showMonth(year*12+month-1);
}
$('prevMonth').onclick=()=>showMonth(cursor-1);
$('nextMonth').onclick=()=>showMonth(cursor+1);
$('open-calendar').onclick=()=>{followSelection();calendar.showModal()};
dates.onchange=followSelection;
$('expand-image').onclick=()=>{
 const image=$('photo-view').querySelector('img');
 image.src=photo.src;image.alt=photo.alt;
 $('photo-view').showModal();
};
for(const dialog of [calendar,$('photo-view')]){
 dialog.querySelector('[data-close]').onclick=()=>dialog.close();
 dialog.onclick=e=>{
  const r=dialog.getBoundingClientRect();
  if(e.target===dialog&&(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom))dialog.close();
 };
}
order.onclick=()=>{
 if(!dates.value)return;
 location.href='/order-tour?'+new URLSearchParams({tourId,dateId:dates.value});
};
async function loadTour(){
 const title=document.querySelector('.tour-header h1');
 dates.disabled=$('open-calendar').disabled=true;
 try{
  const response=await fetch('/api/v1/tours/'+encodeURIComponent(tourId));
  const {data:tour}=await response.json();
  if(!response.ok||!tour?.name)throw Error('Tour unavailable');
  title.textContent=tour.name;
  document.title=tour.name+' · 3TV Tour';
  photo.alt=tour.name;
  if(window.TourPhotos?.cover(tourId)) window.TourPhotos.mount(tourId,photo,tour.name,tour.image);
  else photo.src=tour.image||'/studio/bay.svg';
  const fields={dtq:'sight_seeing',at:'cuisine',dt:'suitable_people',tg:'time_suiable',pt:'transport',km:'sale_description'};
  for(const [key,field] of Object.entries(fields)){
   const entry=document.querySelector('#overview .'+key);
   const value=tour.tourDetail?.[field];
   entry.textContent=value||'';
   entry.closest('.overview-item').hidden=!value;
  }
  $('overview').hidden=!$('overview').querySelector('.overview-item:not([hidden])');
  const price=document.querySelector('.pice p'),unit=document.createElement('span');
  unit.textContent=' / khách';
  price.replaceChildren(Number(tour.price).toLocaleString('vi-VN')+' ₫',unit);
  document.querySelector('.tour-pice-pagecode span').textContent=tour.id;
  document.querySelector('.departure').textContent=tour.departure_point;
  document.dispatchEvent(new Event('tourview'));
  const trips=tour.tourCalendars||[];
  if(!trips.length){
   order.textContent='Chưa có lịch khởi hành';
   dates.add(new Option('Chưa có lịch',''));return;
  }
  for(const trip of trips){
   const day=dayKey(new Date(trip.start_date));
   const option=new Option(day.split('-').reverse().join('/'),trip.id);
   option.dataset.day=day;option.dataset.slot=trip.slot;dates.add(option);
  }
  followSelection();
  dates.disabled=$('open-calendar').disabled=order.disabled=false;
 }catch(error){
  title.textContent='Không tải được thông tin tour. Vui lòng tải lại trang.';
  $('overview').hidden=true;
  order.disabled=true;
  console.error(error);
 }
}
loadTour();
(()=>{
const $=id=>document.getElementById(id), num=x=>Number(x).toLocaleString('vi-VN',{maximumFractionDigits:1}), money=x=>num(x)+' ₫';
const dayMs=86400000,iso=d=>new Date(d).toISOString().slice(0,10),offset=(d,n)=>iso(Date.parse(d)+n*dayMs),fmt=d=>d.split('-').reverse().join('/');
const now=new Date().toLocaleDateString('sv-SE',{timeZone:'Asia/Ho_Chi_Minh'});
const records=JSON.parse($('records').textContent);
const states=[[2,'Hoàn thành','var(--aqua)'],[1,'Đã tiếp nhận','var(--plot)'],[0,'Chờ xử lý','#edac44'],[-1,'Đã hủy','#e07880']];
const icons=['M5 5h14v16H5zM9 3h6v4H9zM8 12h8m-8 4h5','M3 6h17v14H3zM3 6l13-3v3m5 5h-7v4h7z','M3 21v-2a6 6 0 0112 0v2M9 3a4 4 0 100 8 4 4 0 100-8M16 5a3 3 0 010 6m1 2q5 0 5 7','M12 2a10 10 0 100 20 10 10 0 100-20M8 8l8 8M16 8l-8 8'];
let orders=[],inventory=[],filtered=[],series='orders',plot,buckets=[],range='';
function preset(){
 const [y,m]=now.split('-').map(Number),month=(n)=>iso(Date.UTC(y,n-1,1));
 const dates={today:[now,now],week:[offset(now,-6),now],month:[month(m),now],last:[month(m-1),offset(month(m),-1)],quarter:[month(1+3*Math.floor((m-1)/3)),now],year:[month(1),now]};
 const pair=dates[$('period').value];if(pair){[$('from').value,$('until').value]=pair;render()}
}
function metrics(){
 const n=filtered.length,complete=filtered.filter(x=>x.status===2),total=xs=>xs.reduce((s,x)=>s+x.amount,0),v=total(complete),cancelled=filtered.filter(x=>x.status===-1).length;
 const short=v>=1e9?num(v/1e9)+' tỷ ₫':v>=1e6?num(v/1e6)+' tr ₫':money(v);
 const items=[['Tổng đơn đặt',num(n),'Giá trị đơn '+money(total(filtered))],['Doanh thu hoàn thành',short,money(v)],['Lượt khách đã đi',num(complete.reduce((s,x)=>s+x.guests,0)),num(complete.length)+' đơn hoàn thành'],['Tỷ lệ hủy',n?num(cancelled/n*100)+'%':'—',num(cancelled)+' đơn đã hủy']];
 $('metrics').innerHTML=items.map(([label,v,sub],i)=>'<div class="metric"><div class="metric-title">'+label+'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round" stroke-linecap="round"><path d="'+icons[i]+'"/></svg></div><strong>'+v+'</strong><small>'+sub+'</small></div>').join('');
 let start=0;
 const stops=states.map(([id,label,color])=>{const count=filtered.filter(x=>x.status===id).length;const pct=n?100*count/n:0;const prev=start;start+=pct;return {label,color,count,pct,stop:color+' '+prev+'% '+start+'%'}});
 $('ring').style.background=n?'conic-gradient('+stops.map(x=>x.stop).join(',')+')':'var(--faint)';
 $('ring').innerHTML='<div><strong>'+(n?num(stops[0].pct)+'%':'—')+'</strong>Hoàn thành</div>';
 $('statuses').innerHTML=stops.map(x=>'<div class="key"><i style="background:'+x.color+'"></i>'+x.label+'<b>'+x.count+'</b><small>'+num(x.pct)+'%</small></div>').join('');
 return complete
}
function rank(id,rows,group,field){
 const map=new Map();
 for(const r of rows){
  const [key,label,href]=group(r);
  const item=map.get(key)||{label:label||'Chưa phân loại',href,n:0};item.n+=field?r[field]:1;map.set(key,item);
 }
 const top=[...map.values()].sort((a,b)=>b.n-a.n).slice(0,5);
 const parent=$(id);parent.replaceChildren();
 if(!top.length)parent.innerHTML='<p class="no-data">Chưa có dữ liệu trong kỳ.</p>';
 for(const x of top){
  const line=document.createElement('div'),text=document.createElement(x.href?'a':'span'),value=document.createElement('b'),track=document.createElement('div');
  line.className='labelrow';text.textContent=text.title=x.label;if(x.href)text.href=x.href;value.textContent=num(x.n);
  line.append(text,value);track.className='track';track.innerHTML='<b style="width:'+100*x.n/top[0].n+'%"></b>';parent.append(line,track)
 }
}
function heat(){
 const days=['T2','T3','T4','T5','T6','T7','CN'],slots=['00–06','06–09','09–12','12–15','15–18','18–21','21–24'],grid=slots.map(()=>days.map(()=>0));
 for(const r of filtered){grid[[6,9,12,15,18,21,24].findIndex(h=>r.hour<h)][(new Date(r.day).getUTCDay()+6)%7]++}
 const max=Math.max(1,...grid.flat());
 $('heat').innerHTML='<small>Giờ</small>'+days.map(d=>'<small>'+d+'</small>').join('')+grid.map((row,i)=>'<small>'+slots[i]+'</small>'+row.map((n,j)=>'<span title="'+days[j]+' · '+slots[i]+'h · '+n+' đơn" style="background:color-mix(in srgb,#087a94 '+(n?13+87*n/max:0)+'%,var(--faint));color:'+(n/max>.48?'white':'var(--navy)')+'">'+(n||'·')+'</span>').join('')).join('')
}
function groupTime(from,end){
 const length=1+(Date.parse(end)-Date.parse(from))/dayMs,mode=length>100?'tháng':length>31?'7 ngày':length===1?'giờ':'ngày';
 range=mode;
 const map=new Map();
 function key(d,h){return mode==='tháng'?d.slice(0,7):mode==='7 ngày'?offset(from,Math.floor((Date.parse(d)-Date.parse(from))/dayMs/7)*7):mode==='giờ'?String(h).padStart(2,'0')+'h':d}
 for(let i=0;i<(length===1?24:length);i++){const k=key(offset(from,i),i);if(!map.has(k))map.set(k,{label:mode==='tháng'?(length>366?k.slice(5)+'/'+k.slice(2,4):'T'+Number(k.slice(5))):mode==='giờ'?k:fmt(k).slice(0,5),n:0,done:0,value:0})}
 for(const x of filtered){const b=map.get(key(x.day,x.hour));if(!b)continue;b.n++;if(x.status===2){b.done++;b.value+=x.amount}}
 buckets=[...map.values()]
}
function chart(){
 if(!buckets.length)return;
 const colors=getComputedStyle(document.documentElement),c=k=>colors.getPropertyValue('--'+k).trim(),sales=series==='value';
 $('trendText').textContent=sales?'Giá trị đơn hoàn thành theo '+range+' (₫)':'Tổng đơn và đơn hoàn thành theo '+range;
 $('trend').setAttribute('aria-label',$('trendText').textContent);
 if(plot)plot.destroy();
 const ds=(label,k,color)=>({label,data:buckets.map(x=>x[k]),backgroundColor:color,borderColor:color,borderRadius:5,maxBarThickness:28});
 plot=new Chart($('trend'),{type:'bar',data:{labels:buckets.map(x=>x.label),datasets:sales?[ds('Doanh thu','value',c('aqua'))]:[ds('Tổng đơn','n',c('plot')),ds('Hoàn thành','done',c('aqua'))]},options:{animation:false,responsive:true,maintainAspectRatio:false,interaction:{mode:'index',intersect:false},plugins:{legend:{display:!sales,position:'bottom',labels:{color:c('muted'),boxWidth:10,boxHeight:10,padding:16}},tooltip:{callbacks:{label:x=>x.dataset.label+' · '+(sales?money(x.raw):num(x.raw))}}},scales:{x:{grid:{display:false},ticks:{color:c('muted'),maxRotation:0,maxTicksLimit:12}},y:{beginAtZero:true,grid:{color:c('edge')},ticks:{precision:0,color:c('muted'),maxTicksLimit:6,callback:v=>sales?Intl.NumberFormat('vi-VN',{notation:'compact'}).format(v):v}}}}})
}
function render(){
 const a=$('from').value,b=$('until').value,code=$('tour').value,source=$('source').value;
 if(!a||!b||a>b||b>now){$('message').hidden=false;$('message').textContent='Chọn ngày bắt đầu không sau ngày kết thúc và không vượt quá hôm nay.';$('export').disabled=true;return}
 filtered=orders.filter(r=>r.day>=a&&r.day<=b&&(!code||r.code===code)&&(source==='all'||Boolean(r.sample)===(source==='sample')));
 $('rangeText').textContent=fmt(a)+' – '+fmt(b)+'  ·  '+num(filtered.filter(x=>x.sample).length)+' đơn tham khảo trong kỳ';
 $('message').hidden=filtered.length>0;$('message').textContent='Không có đơn trong khoảng đã chọn. Thử đổi bộ lọc thời gian, tour hoặc nguồn dữ liệu.';
 $('export').disabled=!filtered.length;$('results').hidden=false;
 const done=metrics();
 rank('leaders',done,r=>[r.code,r.title,'/detail/'+encodeURIComponent(r.code)]);
 rank('clients',done,r=>[r.uid,r.client]);rank('vehicles',done,r=>[r.vehicle,r.vehicle],'guests');rank('places',done,r=>[r.place,r.place],'guests');
 rank('catalog',inventory,r=>[r.category,r.category]);
 $('catalogText').textContent=inventory.length+' tour · '+num(records.customers)+' tài khoản khách';
 heat();groupTime(a,b);chart()
}
async function pageAll(path,first){
 let result=[];
 for(let i=0;i<1000;i++){
  const response=await fetch(URL_API_SERVER_V1+path+(first?'&pageNumber=':'&page=')+(i+first)+'&size=100');
  if(!response.ok)throw Error('Không lấy được dữ liệu');
  const d=await response.json();result.push(...d.content);if(i+1>=d.totalPages)break
 }
 return result
}
async function load(){
 if(records.rows){orders=records.rows;inventory=records.inventory}
 else{
  // Compatibility with a running server still using the previous controller.
  const [catalog,...groups]=await Promise.all([pageAll('/tours/admin/page?',0),...states.map(([s])=>pageAll('/orders?status='+s,1))]);
  inventory=catalog.map(t=>({code:t.tourId,title:t.name,category:t.nameType}));
  orders=groups.flat().map(x=>{const o=x.tourOrder,t=o.tour;return {id:x.id.tourOrderId,uid:x.id.userId,client:x.user?.name,day:o.orderDate.slice(0,10),hour:+o.orderDate.slice(11,13),code:t.tourId,title:t.name,place:t.tourDestination,vehicle:t.transport?.name,status:+x.status,amount:+o.totalPrice,guests:+o.totalMember,sample:o.note==='3TV-DEMO-20261222'}})
 }
 for(const x of inventory)$('tour').add(new Option(x.title,x.code));
 $('from').max=$('until').max=now; $('from').min=$('until').min='1900-01-01';
 $('period').onchange=preset;
 for(const id of ['from','until'])$(id).onchange=()=>{$('period').value='custom';render()};
 $('tour').onchange=$('source').onchange=render;
 $('filters').onsubmit=e=>{e.preventDefault();render()};
 $('switch').onclick=e=>{if(!e.target.dataset.series)return;series=e.target.dataset.series;for(const btn of $('switch').children)btn.setAttribute('aria-pressed',btn===e.target);chart()};
 window.addEventListener('appearancechange',chart);
 $('export').onclick=()=>{
  const rows=[['Mã đơn','Ngày đặt','Mã tour','Tên tour','Số khách','Giá trị (VND)','Trạng thái','Nguồn'],...filtered.map(r=>[r.id,r.day,r.code,r.title,r.guests,r.amount,states.find(x=>x[0]===r.status)?.[1],r.sample?'Tham khảo':'Hệ thống'])];
  const quote=v=>'"'+String(v??'').replace(/^([=+@\-\s])/,"'$1").replaceAll('"','""')+'"';
  const url=URL.createObjectURL(new Blob(['\uFEFF'+rows.map(row=>row.map(quote).join(',')).join('\r\n')],{type:'text/csv;charset=utf-8'}));
  const a=document.createElement('a');a.href=url;a.download='3TV-'+$('from').value+'-'+$('until').value+'.csv';a.click();setTimeout(()=>URL.revokeObjectURL(url),1000)
 };
 preset()
}
load().catch(error=>{$('rangeText').textContent='Không tải được báo cáo. Kiểm tra kết nối và tải lại trang.';console.error(error)});
})();

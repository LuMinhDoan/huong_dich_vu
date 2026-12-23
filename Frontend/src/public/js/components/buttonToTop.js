let buttonTop = document.querySelector('.button-top');
const pageFooter = document.querySelector('.sea-footer');
if (pageFooter) {
  new IntersectionObserver(([entry]) => {
    buttonTop.hidden = entry.isIntersecting;
  }).observe(pageFooter);
}
buttonTop.addEventListener('click', () => {
  document.body.scrollTop = 0;
  document.documentElement.scrollTop = 0;
});

let visible;
function syncTopButton(){
  const next=window.scrollY>100;
  if(next===visible)return;
  visible=next;
  buttonTop.classList.toggle('active',next);
}
syncTopButton();
window.addEventListener('scroll',syncTopButton,{passive:true});

let username = sessionStorage.getItem('username');
let userId = sessionStorage.getItem('userID');
const header = document.querySelector('.header__content');
if (username && header) {
  header.querySelector('.header__button').hidden=true;
  const account=document.createElement('div');
  account.className='sea-account';
  account.innerHTML=`
    <button type="button" class="profile-toggle" aria-expanded="false" aria-controls="profile-panel">
      <span class="profile-initial"></span><span class="profile-name"></span>
      <svg width="16" height="16" viewBox="0 0 24 24"><path d="m6 9 6 6 6-6"/></svg>
    </button>
    <div id="profile-panel" hidden>
      <div class="profile-id"><span class="profile-initial"></span><div><strong class="profile-name"></strong><small>Tài khoản cá nhân</small></div></div>
      <a><svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21v-2a8 6 0 0 1 16 0v2"/></svg>Chỉnh sửa thông tin</a>
      <button type="button" class="header__infor-item logout"><svg viewBox="0 0 24 24"><path d="M10 4H4v16h6m-1-8h12m-5-5 5 5-5 5"/></svg>Đăng xuất</button>
    </div>`;
  account.querySelector('a').href='/customer/edit/'+encodeURIComponent(userId);
  // Chỉ điều khiển hiển thị. Máy chủ vẫn kiểm tra quyền truy cập /dashboard.
  function showAdminLink(token) {
    try {
      const parts = token.split('.');
      if (parts.length !== 3) return false;
      const payload = parts[1].replace(/-/g, '+').replace(/_/g, '/');
      const { roles, exp } = JSON.parse(atob(payload));
      return Array.isArray(roles) && roles.includes('ROLE_ADMIN')
        && (exp === undefined || (Number.isFinite(exp) && exp * 1000 > Date.now()));
    } catch {
      return false;
    }
  }
  if (showAdminLink(sessionStorage.getItem('jwt'))) {
    const profile = account.querySelector('a');
    const dashboard = document.createElement('a');
    dashboard.href = '/dashboard';
    dashboard.innerHTML = '<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M3 20V10h4v10zm7 0V4h4v16zm7 0V8h4v12z"/></svg>Trang quản trị';
    profile.before(dashboard);
  }
  account.querySelectorAll('.profile-name').forEach(el=>el.textContent=username);
  account.querySelectorAll('.profile-initial').forEach(el=>el.textContent=username.trim().charAt(0).toUpperCase());
  header.append(account);
  const trigger=account.querySelector('.profile-toggle'),panel=account.querySelector('#profile-panel');
  function show(open){panel.hidden=!open;trigger.setAttribute('aria-expanded',String(open))}
  trigger.onclick=()=>show(panel.hidden);
  document.addEventListener('click',e=>{if(!account.contains(e.target))show(false)});
  account.addEventListener('focusout',e=>{if(e.relatedTarget&&!account.contains(e.relatedTarget))show(false)});
  document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!panel.hidden){show(false);trigger.focus()}});
}
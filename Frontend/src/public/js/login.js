document
  .querySelector('.toggle-password')
  .addEventListener('click', function () {
    const passwordInput = document.getElementById('password');
    const icon = this;
    if (passwordInput.type === 'password') {
      passwordInput.type = 'text';
      icon.name = 'eye-outline'; // Đổi icon thành "mở mắt"
    } else {
      passwordInput.type = 'password';
      icon.name = 'eye-off-outline'; // Đổi icon thành "đóng mắt"
    }
  });

const loginForm = document.querySelector('form');
const usernameField = document.getElementById('username');
const passwordField = document.getElementById('password');
const errorMessage = document.createElement('div');
errorMessage.id = 'login-error';
errorMessage.setAttribute('role', 'alert');
errorMessage.style.cssText = 'color:#dc3545;font-size:13px;line-height:1.4;text-align:left;margin-top:6px;';
errorMessage.hidden = true;
passwordField.closest('.password-wrapper').after(errorMessage);

function clearLoginError() {
  errorMessage.hidden = true;
  errorMessage.textContent = '';
}

let attempt = 0;
for (const field of [usernameField, passwordField]) {
  field.setAttribute('aria-describedby', errorMessage.id);
  field.addEventListener('input', () => {
    attempt++;
    clearLoginError();
  });
}

loginForm.addEventListener('submit', async function (event) {
    event.preventDefault();
    const current = ++attempt;
    clearLoginError();
    const username = usernameField.value;
    const password = passwordField.value;
    let authenticated = false;

    // Tạo đối tượng dữ liệu để gửi tới API
    const loginData = {
      emailOrUserName: username, // username từ form
      password: password,
    };

    try {
      // Gửi yêu cầu đăng nhập đến API bằng axios
      const response = await axios.post(
        'http://localhost:8080/api/auth/login',
        loginData
      );

      if (response.status === 200) {
        authenticated = true;
        // Đăng nhập thành công, lấy dữ liệu JWT từ response
        const jwtResponse = response.data.data;
        // Lưu token vào SessionStorage
        sessionStorage.setItem('jwt', jwtResponse.token);
        sessionStorage.setItem('userID', jwtResponse.userId);
        sessionStorage.setItem('username', jwtResponse.userName);
        await axios.post('http://localhost:3124/api/v1/auth/login', {
          userId: jwtResponse.userId,
        });
        // Giải mã token JWT để lấy thông tin người dùng
        const decodedToken = jwt_decode(jwtResponse.token); // Sử dụng jwtResponse.token thay vì jwtToken
        // Kiểm tra role trong token và điều hướng người dùng
        if (decodedToken.roles && decodedToken.roles.includes('ROLE_ADMIN')) {
          // Nếu role là ROLE_ADMIN, điều hướng đến trang dashboard
          window.location.href = '/dashboard';
        } else if (
          decodedToken.roles &&
          decodedToken.roles.includes('ROLE_USER')
        ) {
          // Nếu role là ROLE_USER, điều hướng đến trang chính
          window.location.href = '/';
        } else {
          // Nếu không có role hợp lệ, điều hướng về trang lỗi hoặc trang khác
          window.location.href = '/error';
        }
      }
    } catch (error) {
      if (current !== attempt) return;
      const status = error.response?.status;
      const message = error.response?.data?.message || '';
      const rejected = !authenticated && (status === 401 || /bad credentials/i.test(message));
      errorMessage.hidden = false;
      errorMessage.textContent = rejected
        ? 'Tên tài khoản hoặc mật khẩu không đúng.'
        : error.request && !error.response
          ? 'Không kết nối được máy chủ. Vui lòng thử lại.'
          : 'Đăng nhập thất bại. Vui lòng thử lại.';
    }
  });
const btnRegister = document.querySelector('.register-click');
btnRegister.addEventListener('click', (e) => {
  e.preventDefault();
  window.location.href = `/register`;
});
const btnForgotPassword = document.querySelector('.ip-link');
btnForgotPassword.addEventListener('click', () => {
  document.querySelector('.container-right').style = 'display : none';
  document.querySelector('.reset-password').style = 'display : flex';
});
const btnBack = document.querySelector('.btn-back');
btnBack.addEventListener('click', () => {
  document.querySelector('.container-right').style = 'display : flex';
  document.querySelector('.reset-password').style = 'display : none';
});

async function resetPassword() {
  const email = document.getElementById('email').value;
  console.log(email.trim().length);

  if (email.trim().length > 0) {
    try {
      const respone = await axios.post(
        `http://localhost:8080/api/User/resetPassword?email=${email}`
      );
      if (respone.status == 200) {
        alert(respone.data.message);
      }
    } catch (error) {
      console.log('Gửi yêu cầu đặt lại mật khẩu thất bại ' + error);
      alert('Gửi yêu cầu đặt lại mật khẩu thất bại. Vui lòng kiểm tra lại !');
    }
  } else {
    alert('Nhập chưa đúng');
  }
}

const btnResetSubmit = document.querySelector('.btn-submit-reset');
btnResetSubmit.addEventListener('click', (e) => {
  e.preventDefault();
  resetPassword();
  // document.querySelector(".container-right").style = "display : flex";
  // document.querySelector(".reset-password").style = "display : none"
});

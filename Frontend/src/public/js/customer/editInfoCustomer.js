let buttonSaveInfo = document.querySelector('.button-save-info');
let inputUsername = document.querySelector('#username');
let inputPhoneNumber = document.querySelector('#phonenumber');
let inputEmail = document.querySelector('#email');
let inputAddress = document.querySelector('#address');

function showProfileAlert(title, message, state) {
  const dialog = document.getElementById('profile-alert');
  dialog.dataset.state = state;
  dialog.querySelector('path').setAttribute('d', state === 'success' ? 'M5 12l5 5L20 7' : 'M12 5v9m0 4v.2');
  document.getElementById('profile-heading').textContent = title;
  document.getElementById('profile-message').textContent = message;
  if (!dialog.open) dialog.showModal();
}

let validatedValue = () => {
  let check = true;
  let regex =
    /^[a-zA-ZÀÁÂÃÈÉÊÌÍÒÓÔÕÙÚĂĐĨŨƠàáâãèéêìíòóôõùúăđĩũơƯĂẠẢẤẦẨẪẬẮẰẲẴẶẸẺẼỀỀỂưăạảấầẩẫậắằẳẵặẹẻẽềềểỂếỄỆỈỊỌỎỐỒỔỖỘỚờỞỡỡỤỦỨỪỬỮỰỲỴÝỶỸửữựỲỴÝỶỸ\s]*$/;
  if (inputUsername.value === '') {
    check = false;
    showProfileAlert('Lỗi nhập dữ liệu!', 'Không được để trống tên', 'error');
  }
  if (!regex.test(inputUsername.value) && check) {
    check = false;
    showProfileAlert(
      'Lỗi nhập dữ liệu!',
      'Tên không được chứa số, kí tự đặc biệt',
      'error'
    );
  }
  let regexNumber = /^[0-9]+$/;
  if (!regexNumber.test(inputPhoneNumber.value) && check) {
    check = false;
    showProfileAlert('Lỗi nhập dữ liệu!', 'Số điện thoại chỉ chứa số', 'error');
  }
  let regexEmail = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
  if (!regexEmail.test(inputEmail.value) && check) {
    check = false;
    showProfileAlert('Lỗi nhập dữ liệu!', 'Email không hợp lệ', 'error');
  }
  if (inputAddress.value === '') {
    check = false;
    showProfileAlert('Lỗi nhập dữ liệu!', 'Không được để trống địa chỉ', 'error');
  }
  return check;
};

let handleUpdateInfo = async () => {
  let userId = sessionStorage.getItem('userID');
  try {
    let res = await axios.put(`http://localhost:3124/api/v1/users/${userId}`, {
      email: inputEmail.value,
      phoneNumber: inputPhoneNumber.value,
      address: inputAddress.value,
      name: inputUsername.value,
    });
    showProfileAlert('Đã lưu thay đổi', 'Thông tin cá nhân đã được cập nhật.', 'success');
  } catch (error) {
    let errorMessage = error.response?.data?.message || 'Không thể lưu thay đổi. Vui lòng thử lại.';
    showProfileAlert('Lỗi!', errorMessage, 'error');
    return;
  }
};

buttonSaveInfo.addEventListener('click', async () => {
  let check = validatedValue();
  if (!check) return;
  await handleUpdateInfo();
});

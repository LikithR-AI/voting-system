async function register() {
  const msg = document.getElementById('msg');
  const data = {
    voter_id: document.getElementById('voter_id').value.trim(),
    full_name: document.getElementById('full_name').value.trim(),
    dob: document.getElementById('dob').value,
    state: document.getElementById('state').value,
    constituency: document.getElementById('constituency').value.trim(),
    phone: document.getElementById('phone').value.trim(),
    password: document.getElementById('password').value
  };

  if (Object.values(data).some(value => !value)) {
    msg.innerHTML = '<p class="error-msg">❌ Please fill all fields.</p>';
    return;
  }

  const res = await apiPost('/auth/register', data);

  if (res.error) {
    msg.innerHTML = `<p class="error-msg">❌ ${res.error}</p>`;
  } else {
    localStorage.setItem('phone', data.phone);
    if (res.dev_otp) localStorage.setItem('dev_otp', res.dev_otp);
    msg.innerHTML = `<p class="success-msg">✅ OTP sent! Demo OTP: <strong>${res.dev_otp || 'check backend terminal'}</strong></p>`;
    setTimeout(() => window.location.href = 'otp-verify.html', 2000);
  }
}

async function verifyOTP() {
  const phone = localStorage.getItem('phone');
  const otp = document.getElementById('otp').value;
  const res = await apiPost('/auth/verify-otp', { phone, otp });
  const msg = document.getElementById('msg');

  if (res.error) {
    msg.innerHTML = `<p class="error-msg">❌ ${res.error}</p>`;
  } else {
    localStorage.removeItem('dev_otp');
    msg.innerHTML = `<p class="success-msg">✅ Verified! Redirecting to login...</p>`;
    setTimeout(() => window.location.href = 'login.html', 1500);
  }
}

async function resendOTP() {
  const phone = localStorage.getItem('phone');
  const msg = document.getElementById('msg');

  if (!phone) {
    msg.innerHTML = '<p class="error-msg">❌ Register first so we know your phone number.</p>';
    return;
  }

  const res = await apiPost('/auth/resend-otp', { phone });
  if (res.error) {
    msg.innerHTML = `<p class="error-msg">❌ ${res.error}</p>`;
  } else {
    if (res.dev_otp) localStorage.setItem('dev_otp', res.dev_otp);
    msg.innerHTML = `<p class="success-msg">✅ New demo OTP: <strong>${res.dev_otp || 'check backend terminal'}</strong></p>`;
  }
}

async function login() {
  const data = {
    voter_id: document.getElementById('voter_id').value,
    password: document.getElementById('password').value
  };

  const res = await apiPost('/auth/login', data);
  const msg = document.getElementById('msg');

  if (res.error) {
    msg.innerHTML = `<p class="error-msg">❌ ${res.error}</p>`;
  } else {
    localStorage.setItem('token', res.token);
    localStorage.setItem('voter_id', res.voter_id);
    localStorage.setItem('full_name', res.full_name || '');
    localStorage.setItem('state', res.state || '');
    localStorage.setItem('constituency', res.constituency || '');

    if (res.has_voted) {
      window.location.href = 'results.html';
    } else {
      window.location.href = 'voting-booth.html';
    }
  }
}

function logout() {
  localStorage.clear();
  window.location.href = 'login.html';
}

async function adminLogin() {
  const data = {
    username: document.getElementById('username').value,
    password: document.getElementById('password').value
  };

  const res = await apiPost('/admin/login', data);
  const msg = document.getElementById('msg');

  if (res.error) {
    msg.innerHTML = `<p class="error-msg">❌ ${res.error}</p>`;
  } else {
    localStorage.setItem('token', res.token);
    window.location.href = 'dashboard.html';
  }
}

async function loadConstituencyOptions() {
  const stateSelect = document.getElementById('state');
  const constituencySelect = document.getElementById('constituency');
  if (!stateSelect || !constituencySelect) return;

  const fallbackLocations = [
    { state: 'Karnataka', constituency: 'Bangalore South' },
    { state: 'Karnataka', constituency: 'Bangalore North' },
    { state: 'Karnataka', constituency: 'Mysore' },
    { state: 'Karnataka', constituency: 'Gulbarga' },
    { state: 'Maharashtra', constituency: 'Mumbai North' },
    { state: 'Maharashtra', constituency: 'Mumbai South' },
    { state: 'Maharashtra', constituency: 'Pune' },
    { state: 'Maharashtra', constituency: 'Baramati' },
    { state: 'Uttar Pradesh', constituency: 'Lucknow' },
    { state: 'Uttar Pradesh', constituency: 'Kannauj' },
    { state: 'Uttar Pradesh', constituency: 'Amethi' },
    { state: 'Uttar Pradesh', constituency: 'Mainpuri' },
    { state: 'Uttar Pradesh', constituency: 'Varanasi' },
    { state: 'Tamil Nadu', constituency: 'Chennai Central' },
    { state: 'Tamil Nadu', constituency: 'Chennai South' },
    { state: 'Tamil Nadu', constituency: 'Coimbatore' },
    { state: 'Tamil Nadu', constituency: 'Thoothukudi' },
    { state: 'Delhi', constituency: 'New Delhi' },
    { state: 'Delhi', constituency: 'North East Delhi' },
    { state: 'Delhi', constituency: 'West Delhi' },
    { state: 'West Bengal', constituency: 'Diamond Harbour' },
    { state: 'West Bengal', constituency: 'Ghatal' },
    { state: 'West Bengal', constituency: 'Medinipur' },
    { state: 'West Bengal', constituency: 'Jadavpur' },
    { state: 'West Bengal', constituency: 'Kolkata North' },
    { state: 'Gujarat', constituency: 'Gandhinagar' },
    { state: 'Gujarat', constituency: 'Porbandar' },
    { state: 'Gujarat', constituency: 'Navsari' },
    { state: 'Rajasthan', constituency: 'Jodhpur' },
    { state: 'Rajasthan', constituency: 'Jaipur' },
    { state: 'Rajasthan', constituency: 'Tonk' },
    { state: 'Bihar', constituency: 'Nalanda' },
    { state: 'Bihar', constituency: 'Raghopur' },
    { state: 'Bihar', constituency: 'Hajipur' },
    { state: 'Punjab', constituency: 'Sangrur' },
    { state: 'Punjab', constituency: 'Patiala' },
    { state: 'Punjab', constituency: 'Ludhiana' },
    { state: 'Telangana', constituency: 'Hyderabad' },
    { state: 'Telangana', constituency: 'Nalgonda' },
    { state: 'Kerala', constituency: 'Thiruvananthapuram' },
    { state: 'Kerala', constituency: 'Alappuzha' }
  ];

  const escapeOption = value => String(value).replace(/[&<>"']/g, char => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;'
  })[char]);

  let locations = fallbackLocations;

  const renderLocations = () => {
    const selectedState = stateSelect.value;
    const selectedConstituency = constituencySelect.value;
    const states = [...new Set(locations.map(item => item.state))];

    stateSelect.innerHTML = '<option value="">Select State</option>' + states.map(state => `<option value="${escapeOption(state)}">${escapeOption(state)}</option>`).join('');
    stateSelect.value = selectedState;

    renderConstituencies();

    if (selectedConstituency) {
      constituencySelect.value = selectedConstituency;
    }
  };

  const renderConstituencies = () => {
    const selectedState = stateSelect.value;
    constituencySelect.disabled = !selectedState;

    if (!selectedState) {
      constituencySelect.innerHTML = '<option value="">Select State First</option>';
      return;
    }

    const options = locations
      .filter(item => item.state === selectedState)
      .map(item => `<option value="${escapeOption(item.constituency)}">${escapeOption(item.constituency)}</option>`)
      .join('');

    constituencySelect.innerHTML = '<option value="">Select Constituency</option>' + options;
  };

  stateSelect.addEventListener('change', () => {
    constituencySelect.value = '';
    renderConstituencies();
  });
  renderLocations();

  const response = await apiGet('/parties/constituencies');
  if (Array.isArray(response) && response.length) {
    locations = response;
    renderLocations();
  } else if (!Array.isArray(response)) {
    const msg = document.getElementById('msg');
    if (msg) {
      msg.innerHTML = `<p class="error-msg">Could not load states from backend, using built-in list. ${response.error || ''}</p>`;
    }
  }
}

document.addEventListener('DOMContentLoaded', () => {
  loadConstituencyOptions();

  const otpInput = document.getElementById('otp');
  const savedOtp = localStorage.getItem('dev_otp');
  if (otpInput && savedOtp) {
    document.getElementById('msg').innerHTML = `<p class="success-msg">Demo OTP: <strong>${savedOtp}</strong></p>`;
  }
});

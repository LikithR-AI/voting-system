const BASE_URL = 'http://localhost:5000/api';

function apiPath(...parts) {
  return parts.map(part => encodeURIComponent(part)).join('/');
}

async function apiPost(endpoint, data) {
  const token = localStorage.getItem('token');
  try {
    const res = await fetch(BASE_URL + endpoint, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        ...(token && { 'Authorization': `Bearer ${token}` })
      },
      body: JSON.stringify(data)
    });
    const payload = await res.json().catch(() => ({}));
    if (!res.ok) return { error: payload.error || `Request failed with status ${res.status}` };
    return payload;
  } catch (err) {
    return { error: 'Backend is not reachable. Make sure ./run.sh is running.' };
  }
}

async function apiGet(endpoint) {
  const token = localStorage.getItem('token');
  try {
    const res = await fetch(BASE_URL + endpoint, {
      headers: {
        ...(token && { 'Authorization': `Bearer ${token}` })
      }
    });
    const payload = await res.json().catch(() => ({}));
    if (!res.ok) return { error: payload.error || `Request failed with status ${res.status}` };
    return payload;
  } catch (err) {
    return { error: 'Backend is not reachable. Make sure ./run.sh is running.' };
  }
}

let selectedCandidateId = null;

function escapeHTML(value) {
  return String(value ?? '').replace(/[&<>"']/g, char => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;'
  })[char]);
}

async function loadCandidates() {
  const token = localStorage.getItem('token');
  if (!token) {
    window.location.href = 'login.html';
    return;
  }

  const state = localStorage.getItem('state') || 'Karnataka';
  const constituency = localStorage.getItem('constituency') || 'Bangalore South';
  document.getElementById('constituency-label').textContent = `Constituency: ${constituency}, ${state}`;
  document.getElementById('voter-name').textContent = localStorage.getItem('full_name') || '';

  const candidates = await apiGet(`/parties/candidates/${apiPath(state, constituency)}`);
  const grid = document.getElementById('candidates-grid');

  if (!Array.isArray(candidates)) {
    grid.innerHTML = `<p>${escapeHTML(candidates.error || 'Unable to load candidates.')}</p>`;
    return;
  }

  if (candidates.length === 0) {
    grid.innerHTML = '<p>No candidates found for your constituency.</p>';
    return;
  }

  grid.innerHTML = candidates.map(c => `
    <div class="candidate-card" id="card-${c.candidate_id}" onclick="selectCandidate(${c.candidate_id})">
      <div class="party-symbol"><img class="chakra-icon" src="../assets/ashoka-chakra.svg" alt="Ashoka Chakra"></div>
      <div class="candidate-name">${escapeHTML(c.name)}</div>
      <div class="party-name">${escapeHTML(c.party_name)}</div>
      <div class="party-abbr">${escapeHTML(c.abbreviation)}</div>
    </div>
  `).join('');
}

function selectCandidate(id) {
  document.querySelectorAll('.candidate-card').forEach(c => c.classList.remove('selected'));
  document.getElementById(`card-${id}`).classList.add('selected');
  selectedCandidateId = id;
  document.getElementById('msg').innerHTML = '<p style="color:#138808">Selection locked. Review once before submitting.</p>';
}

function selectNOTA() {
  selectedCandidateId = 'NOTA';
  document.querySelectorAll('.candidate-card').forEach(c => c.classList.remove('selected'));
  document.getElementById('msg').innerHTML = '<p style="color:orange">NOTA selected</p>';
}

async function castVote() {
  if (!selectedCandidateId) {
    document.getElementById('msg').innerHTML = '<p style="color:red">Please select a candidate first!</p>';
    return;
  }

  if (!confirm('Are you sure? Your vote cannot be changed!')) return;

  const res = await apiPost('/votes/cast', { candidate_id: selectedCandidateId });

  if (res.error) {
    document.getElementById('msg').innerHTML = `<p style="color:red">❌ ${res.error}</p>`;
  } else {
    window.location.href = 'confirmation.html';
  }
}

loadCandidates();

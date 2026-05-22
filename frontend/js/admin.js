async function loadDashboard() {
  const [voters, results] = await Promise.all([
    apiGet('/admin/voters'),
    apiGet('/admin/results')
  ]);

  if (!Array.isArray(voters)) {
    document.getElementById('stats').innerHTML = `<div class="stat-card"><div class="label">${voters.error || 'Unable to load dashboard'}</div></div>`;
    return;
  }

  const voted = voters.filter(v => v.has_voted).length;
  const verified = voters.filter(v => v.is_verified).length;
  const totalVotes = Array.isArray(results)
    ? results.reduce((sum, row) => sum + Number(row.total_votes || 0), 0)
    : voted;

  document.getElementById('stats').innerHTML = `
    <div class="stat-card">
      <div class="number">${voters.length}</div>
      <div class="label">Total Registered Voters</div>
    </div>
    <div class="stat-card">
      <div class="number">${totalVotes}</div>
      <div class="label">Ballots Recorded</div>
    </div>
    <div class="stat-card">
      <div class="number">${voters.length - voted}</div>
      <div class="label">Sample Voters Pending</div>
    </div>
    <div class="stat-card">
      <div class="number">${voters.length ? Math.round((voted/voters.length)*100) : 0}%</div>
      <div class="label">Voter Turnout</div>
    </div>
    <div class="stat-card">
      <div class="number">${verified}</div>
      <div class="label">Verified Voters</div>
    </div>
    <div class="stat-card">
      <div class="number"><span class="pulse-dot"></span> Live</div>
      <div class="label">Election Monitor</div>
    </div>
  `;

  renderStateTurnout(voters);
  renderActivity(voters);
}

function escapeHTML(value) {
  return String(value ?? '').replace(/[&<>"']/g, char => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;'
  })[char]);
}

function adminLogout() {
  localStorage.clear();
  window.location.href = 'login.html';
}

function renderStateTurnout(voters) {
  const stateMap = {};

  voters.forEach(v => {
    if (!stateMap[v.state]) stateMap[v.state] = { total: 0, voted: 0 };
    stateMap[v.state].total += 1;
    if (v.has_voted) stateMap[v.state].voted += 1;
  });

  const rows = Object.entries(stateMap)
    .sort((a, b) => b[1].total - a[1].total)
    .map(([state, data]) => {
      const percent = data.total ? Math.round((data.voted / data.total) * 100) : 0;
      return `
        <div class="turnout-row">
          <strong>${escapeHTML(state)}</strong>
          <div class="turnout-track"><div class="turnout-fill" style="width:${percent}%"></div></div>
          <span>${percent}%</span>
        </div>
      `;
    }).join('');

  const el = document.getElementById('state-turnout');
  if (el) el.innerHTML = rows || '<p style="color:#888">No voter data yet.</p>';
}

function renderActivity(voters) {
  const recent = voters.slice(0, 6).map(v => `
    <div class="activity-item">
      <span>${escapeHTML(v.full_name)}</span>
      <strong style="color:${v.has_voted ? '#138808' : '#FF9933'}">${v.has_voted ? 'Voted' : 'Pending'}</strong>
    </div>
  `).join('');

  const el = document.getElementById('activity-feed');
  if (el) el.innerHTML = recent || '<p style="color:#888">No activity yet.</p>';
}

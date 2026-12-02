const search = document.querySelector('#search');
if (search) {
  function filterRows() {
    const term = search.value.trim();
    const matches = trafficData.samples.filter(row => row[0].includes(term));
    const body = document.querySelector('#rows');
    body.replaceChildren();
    for (const row of matches) {
      const tr = body.insertRow();
      for (const value of row) tr.insertCell().textContent = value;
    }
    document.querySelector('#count').textContent = matches.length + ' matching hours';
  }
  search.addEventListener('input', filterRows);
  filterRows();
}

const day = document.querySelector('#daytype');
if (day) {
  function showProfile() {
    const values = trafficData.profiles[day.value];
    const peak = Math.max(...values);
    const peakHour = values.indexOf(peak);
    document.querySelector('#peak').textContent = day.value + ' peak at ' + peakHour + ':00 · ' + peak.toLocaleString() + ' vehicles/hour';
    const bars = document.querySelector('#bars');
    bars.replaceChildren();
    values.forEach((value, hour) => {
      const bar = document.createElement('div');
      const label = String(hour).padStart(2,'0') + ':00';
      bar.title = label + ' · ' + value.toLocaleString() + ' vehicles/hour';
      bar.setAttribute('aria-label', bar.title);
      bar.setAttribute('role', 'img');
      bar.style.height = (100 * value / 7000) + '%';
      if (hour === peakHour) bar.className = 'peak';
      if (hour % 4 === 0) {
        const tick = document.createElement('span');
        tick.textContent = hour;
        bar.append(tick);
      }
      bars.append(bar);
    });
  }
  day.addEventListener('change', showProfile);
  showProfile();
}

for (const output of document.querySelectorAll('.query')) {
  output.addEventListener('toggle', () => {
    output.querySelector('summary').textContent = output.open ? 'Hide query output' : 'Show query output';
  });
}

const hourSlider = document.querySelector('#hour');
if (hourSlider) {
  function compareHours() {
    const hour = Number(hourSlider.value);
    document.querySelector('#hour-label').textContent = String(hour).padStart(2, '0') + ':00';
    const format = value => Math.round(value).toLocaleString();
    document.querySelector('#comparison').textContent =
      'Weekdays average ' + format(trafficData.profiles.Weekday[hour]) +
      ' vehicles at this hour. Weekends average ' + format(trafficData.profiles.Weekend[hour]) + '.';
  }
  hourSlider.addEventListener('input', compareHours);
  compareHours();
}

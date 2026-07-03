<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>RL Solo Challenge</title>
  <style>
    body {
      font-family: Arial;
      background: #0f0f0f;
      color: white;
      text-align: center;
      margin: 0;
      padding: 20px;
    }

    h1 {
      color: #00ff99;
    }

    .player {
      background: #1c1c1c;
      padding: 10px;
      margin: 10px auto;
      width: 300px;
      border-radius: 10px;
    }

    button {
      padding: 10px;
      margin-top: 10px;
      cursor: pointer;
    }

    input {
      padding: 8px;
      width: 80px;
      text-align: center;
    }
  </style>
</head>

<body>

<h1>🏆 RL Solo Challenge</h1>

<div id="players"></div>

<hr>

<h3>➕ Ajouter un résultat</h3>

<select id="playerSelect"></select>
<br><br>

<input id="points" type="number" placeholder="+ / -" />
<br><br>

<button onclick="addPoints()">Ajouter</button>

<script>
let players = {
  "Toi": 0,
  "Max": 0,
  "Léo": 0
};

function render() {
  let div = document.getElementById("players");
  div.innerHTML = "";

  let select = document.getElementById("playerSelect");
  select.innerHTML = "";

  for (let p in players) {
    div.innerHTML += `<div class="player"><b>${p}</b><br>${players[p]} pts</div>`;
    select.innerHTML += `<option value="${p}">${p}</option>`;
  }
}

function addPoints() {
  let player = document.getElementById("playerSelect").value;
  let points = parseInt(document.getElementById("points").value);

  if (!isNaN(points)) {
    players[player] += points;
    document.getElementById("points").value = "";
    render();
  }
}

render();
</script>

</body>
</html>

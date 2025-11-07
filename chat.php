<!-- chat.html -->
<div id="chat-box"></div>
<input type="text" id="message">
<button onclick="sendMessage()">Enviar</button>

<script>
const socket = new WebSocket('ws://192.168.52.241:8090');

socket.onmessage = function(event) {
  const box = document.getElementById('chat-box');
  const p = document.createElement('p');
  p.textContent = event.data;
  box.appendChild(p);
};

function sendMessage() {
  const input = document.getElementById('message');
  socket.send(input.value);
  input.value = '';
}
</script>

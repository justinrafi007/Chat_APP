<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>RAFI Chat</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <style>
    /* General */
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Arial, sans-serif;
      background: var(--bg, #f4f7fa);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      align-items: center;
      transition: background .3s;
    }
    .chat-container {
      margin: 32px 0 0 0;
      background: #fff;
      border-radius: 18px;
      box-shadow: 0 8px 32px rgba(40,40,80,0.12);
      width: 98vw;
      max-width: 470px;
      display: flex;
      flex-direction: column;
      min-height: 70vh;
      position: relative;
      transition: background .3s;
    }
    .chat-header {
      display: flex;
      align-items: center;
      padding: 18px 18px 10px 18px;
      background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
      color: #fff;
      border-top-left-radius: 18px;
      border-top-right-radius: 18px;
      justify-content: space-between;
    }
    .chat-header .title {
      font-weight: 600;
      font-size: 1.25em;
      letter-spacing: 2px;
    }
    .chat-header .right {
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .online-users {
      font-size: 0.95em;
      background: rgba(255,255,255,0.13);
      padding: 3px 12px;
      border-radius: 16px;
      display: inline-block;
    }
    .theme-toggle {
      cursor: pointer;
      background: transparent;
      border: none;
      color: #fff;
      font-size: 1.15em;
      padding: 4px 8px;
      border-radius: 7px;
      transition: background .18s;
    }
    .theme-toggle:hover {
      background: rgba(255,255,255,0.2);
    }
    /* Chat area */
    .chat-main {
      flex: 1;
      display: flex;
      gap: 0;
      overflow: hidden;
      background: var(--main-bg, #f4f7fa);
      border-radius: 0 0 18px 18px;
      position: relative;
      transition: background .3s;
    }
    .users-list {
      border-right: 1px solid #e5e9f2;
      background: #f7f8fa;
      min-width: 98px;
      max-width: 120px;
      padding: 16px 7px 0 7px;
      font-size: 0.9em;
      color: #333;
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 12px;
      overflow-y: auto;
    }
    .users-list .user-row {
      display: flex;
      align-items: center;
      gap: 7px;
      margin-bottom: 2px;
    }
    .users-list .avatar {
      width: 28px; height: 28px;
      border-radius: 50%;
      background: #2575fc;
      color: #fff;
      font-weight: 600;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1em;
      letter-spacing: 1px;
    }
    /* Chat messages area */
    .messages-area {
      flex: 1;
      display: flex;
      flex-direction: column;
      padding: 12px 0 8px 0;
      background: transparent;
      overflow-y: auto;
      min-height: 260px;
      max-height: 51vh;
      position: relative;
    }
    .msg-bubble {
      display: flex;
      align-items: flex-end;
      margin-bottom: 14px;
      padding: 0 14px;
      position: relative;
      gap: 10px;
    }
    .msg-bubble.own {
      flex-direction: row-reverse;
    }
    .msg-bubble .avatar {
      width: 32px; height: 32px;
      font-size: 1.02em;
      background: #6a11cb;
      color: #fff;
    }
    .msg-bubble.own .avatar {
      background: #2575fc;
      color: #fff;
    }
    .msg-content {
      background: #f1f5fb;
      border-radius: 13px;
      padding: 9px 14px 7px 14px;
      max-width: 71vw;
      font-size: 1.07em;
      color: #313c4b;
      box-shadow: 0 2px 7px rgba(60,70,110,0.05);
      position: relative;
      min-width: 60px;
      word-break: break-word;
      transition: background .3s;
    }
    .msg-bubble.own .msg-content {
      background: #2575fc;
      color: #fff;
    }
    .msg-meta {
      font-size: 0.82em;
      color: #999;
      margin-top: 2px;
      text-align: right;
      margin-right: 4px;
    }
    .msg-bubble.own .msg-meta {
      color: #e4eafb;
    }
    /* System messages */
    .system-msg {
      text-align: center;
      color: #a2a7b6;
      font-style: italic;
      font-size: 0.99em;
      margin: 7px 0;
      padding: 0 10px;
    }
    .typing-indicator {
      font-size: 0.96em;
      color: #2070db;
      font-style: italic;
      margin-left: 6px;
      margin-bottom: 2px;
    }
    /* Input area */
    .chat-input-row {
      display: flex;
      align-items: center;
      padding: 9px 16px 13px 16px;
      background: #f8faff;
      border-radius: 0 0 18px 18px;
      gap: 8px;
    }
    .chat-input-row input[type="text"] {
      flex: 1;
      border: 1px solid #dbe6f6;
      border-radius: 9px;
      padding: 11px 14px;
      font-size: 1.08em;
      outline: none;
      background: #fff;
      transition: border-color .2s;
    }
    .chat-input-row input[type="text"]:focus {
      border-color: #2575fc;
    }
    .chat-input-row button {
      padding: 9px 18px;
      border: none;
      border-radius: 7px;
      background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
      color: #fff;
      font-size: 1.1em;
      cursor: pointer;
      font-weight: 600;
      transition: background .2s;
    }
    .chat-input-row button:hover {
      background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
    }
    /* Light/Dark Theme */
    body.dark {
      --bg: #192036;
      --main-bg: #232b45;
    }
    body.dark .chat-container {
      background: #232b45;
      color: #e3e5ee;
    }
    body.dark .chat-header {
      background: linear-gradient(90deg, #111b32 0%, #4527a0 100%);
      color: #fff;
    }
    body.dark .users-list {
      background: #232b45;
      border-color: #33384e;
      color: #d1dbe8;
    }
    body.dark .messages-area {
      background: #232b45;
    }
    body.dark .msg-content {
      background: #313d5c;
      color: #fff;
    }
    body.dark .msg-bubble.own .msg-content {
      background: #4527a0;
      color: #fff;
    }
    body.dark .chat-input-row {
      background: #202849;
    }
    body.dark .chat-input-row input[type="text"] {
      background: #232b45;
      color: #fff;
      border-color: #334368;
    }
    body.dark .chat-input-row input[type="text"]:focus {
      border-color: #6a11cb;
    }
    /* Responsive */
    @media (max-width: 600px) {
      .chat-container {
        max-width: 100vw;
        border-radius: 0;
      }
      .users-list { min-width: 62px; max-width: 62px; font-size: 0.82em; }
      .chat-header { flex-direction: column; align-items: flex-start; gap: 6px; }
    }
  </style>
</head>
<body>
  <div class="chat-container">
    <div class="chat-header">
      <span class="title">RAFI Chat</span>
      <div class="right">
        <span id="onlineUsers" class="online-users">Online: 1</span>
        <button class="theme-toggle" id="themeToggle" title="Toggle light/dark mode">🌙</button>
      </div>
    </div>
    <div class="chat-main">
      <div class="users-list" id="usersList">
        <!-- Active users avatars will go here -->
      </div>
      <div class="messages-area" id="messagesArea"></div>
    </div>
    <form class="chat-input-row" onsubmit="sendMessage(); return false;">
      <input id="input" type="text" autocomplete="off" placeholder="Type your message..." required>
      <button type="submit">Send</button>
    </form>
  </div>
  <script>
    // --- Utility: Avatar Color from Username ---
    function stringToColor(str) {
      let hash = 0;
      for (let i = 0; i < str.length; i++) {
        hash = str.charCodeAt(i) + ((hash << 5) - hash);
      }
      let color = '#';
      for (let i = 0; i < 3; i++) {
        let value = (hash >> (i * 8)) & 0xff;
        color += ('00' + value.toString(16)).substr(-2);
      }
      return color;
    }
    function initials(name) {
      return name ? name.split(' ').map(w => w[0]).join('').slice(0,2).toUpperCase() : '?';
    }

    // --- Theme toggle ---
    const themeBtn = document.getElementById('themeToggle');
    themeBtn.onclick = () => {
      document.body.classList.toggle('dark');
      themeBtn.textContent = document.body.classList.contains('dark') ? '☀️' : '🌙';
    }
    // Persist theme
    if (localStorage.getItem('rafichat_theme') === 'dark') {
      document.body.classList.add('dark');
      themeBtn.textContent = '☀️';
    }
    themeBtn.addEventListener('click', () => {
      localStorage.setItem('rafichat_theme', document.body.classList.contains('dark') ? 'dark' : 'light');
    });

    // --- Chat logic ---
    let username = localStorage.getItem("chat_username");
    if (!username) {
      alert("No username found. Please enter through the welcome page.");
      window.location.href = "index.jsp";
    }
    let ws = new WebSocket("ws://" + location.host + "${pageContext.request.contextPath}/chat");
    let myUserList = [username];

    // UI refs
    const input = document.getElementById("input");
    const messagesArea = document.getElementById("messagesArea");
    const onlineUsers = document.getElementById("onlineUsers");
    const usersListDiv = document.getElementById("usersList");

    // Focus input on load
    window.onload = () => {
      input.focus();
      updateUserList();
    };

    // --- User List management ---
    function updateUserList() {
      usersListDiv.innerHTML = '';
      myUserList.forEach(user => {
        const row = document.createElement('div');
        row.className = 'user-row';
        const av = document.createElement('div');
        av.className = 'avatar';
        av.textContent = initials(user);
        av.style.background = stringToColor(user);
        row.appendChild(av);
        const nm = document.createElement('span');
        nm.textContent = user === username ? "You" : user;
        row.appendChild(nm);
        usersListDiv.appendChild(row);
      });
    }

    // --- Send message ---
    function sendMessage() {
      let msg = input.value.trim();
      if(msg === "") return;
      ws.send(username + ": " + msg);
      input.value = "";
      input.focus();
    }

    // --- Typing indicator ---
    let typingTimeout;
    input.addEventListener("input", function() {
      ws.send(username + " is typing...");
      clearTimeout(typingTimeout);
      typingTimeout = setTimeout(function() {
        ws.send(""); // Clear typing notification
      }, 900);
    });

    // --- WebSocket message handler ---
    ws.onmessage = function(event) {
      let data = event.data;

      // Online user count
      if(data.startsWith("***") && data.endsWith("online ***")) {
        let count = data.replace(/\*{3}/g, "").replace("user(s) online", "").trim();
        onlineUsers.textContent = "Online: " + (count || "1");
        return;
      }

      // System message
      if(data.startsWith("[SYS]")) {
        let line = data.replace("[SYS]", "").trim();
        addSystemMsg(line);
        // Try to update user list if join/leave
        if(line.endsWith("joined the chat.") || line.endsWith("left the chat.")) {
          // Parse username
          let nm = line.split(" ")[0];
          if(line.endsWith("joined the chat.")) {
            if(!myUserList.includes(nm)) myUserList.push(nm);
          } else if(line.endsWith("left the chat.")) {
            myUserList = myUserList.filter(u => u !== nm);
          }
          updateUserList();
        }
        return;
      }

      // Typing indicator
      if(data.endsWith("is typing...")) {
        showTyping(data);
        return;
      }

      // Regular chat message [HH:mm:ss] username: message
      if(data !== "") {
        addMessageBubble(data);
      }
    };

    // --- Render chat message bubble ---
    function addMessageBubble(line) {
      // Format: [HH:mm:ss] username: message
      let match = line.match(/^\[(\d{2}:\d{2}:\d{2})\] (.*?): (.*)$/);
      if(match) {
        let time = match[1], user = match[2], msg = match[3];
        let bubble = document.createElement('div');
        bubble.className = "msg-bubble" + (user === username ? " own" : "");
        let av = document.createElement('div');
        av.className = 'avatar';
        av.textContent = initials(user);
        av.style.background = stringToColor(user);
        bubble.appendChild(av);

        let content = document.createElement('div');
        content.className = 'msg-content';
        content.innerHTML = msg;
        bubble.appendChild(content);

        let meta = document.createElement('div');
        meta.className = 'msg-meta';
        meta.textContent = (user === username ? "You" : user) + " • " + time;
        bubble.appendChild(meta);

        messagesArea.appendChild(bubble);
        messagesArea.scrollTop = messagesArea.scrollHeight;
        // Add to user list if new
        if(!myUserList.includes(user)) {
          myUserList.push(user);
          updateUserList();
        }
      } else {
        // Fallback: plain line
        addSystemMsg(line);
      }
    }

    function addSystemMsg(msg) {
      let div = document.createElement('div');
      div.className = 'system-msg';
      div.textContent = msg;
      messagesArea.appendChild(div);
      messagesArea.scrollTop = messagesArea.scrollHeight;
    }

    function showTyping(message) {
      let typingDiv = document.getElementById("typingDiv");
      if(!typingDiv) {
        typingDiv = document.createElement('div');
        typingDiv.id = "typingDiv";
        typingDiv.className = "typing-indicator";
        messagesArea.appendChild(typingDiv);
      }
      typingDiv.textContent = message;
      setTimeout(() => {
        if(typingDiv) typingDiv.textContent = '';
      }, 1000);
      messagesArea.scrollTop = messagesArea.scrollHeight;
    }
  </script>
</body>
</html>
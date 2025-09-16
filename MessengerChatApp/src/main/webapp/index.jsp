<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>Welcome to RAFI Chat</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Arial, sans-serif;
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .welcome-box {
      background: #fff;
      border-radius: 16px;
      box-shadow: 0 8px 24px rgba(40,40,80,0.18);
      padding: 40px 24px 32px 24px;
      max-width: 340px;
      width: 100%;
      text-align: center;
    }
    .welcome-box h1 {
      color: #2575fc;
      margin-bottom: 30px;
      font-size: 2em;
      letter-spacing: 2px;
    }
    .welcome-box label {
      font-size: 1.1em;
      color: #222;
      margin-bottom: 12px;
      display: block;
    }
    .welcome-box input[type="text"] {
      width: 80%;
      padding: 10px 12px;
      margin-bottom: 16px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-size: 1.1em;
      outline: none;
      transition: border-color .2s;
    }
    .welcome-box input[type="text"]:focus {
      border-color: #2575fc;
    }
    .welcome-box button {
      background: linear-gradient(90deg, #2575fc 0%, #6a11cb 100%);
      color: #fff;
      border: none;
      border-radius: 8px;
      padding: 10px 28px;
      font-size: 1.1em;
      cursor: pointer;
      transition: background .2s;
    }
    .welcome-box button:hover {
      background: linear-gradient(90deg, #6a11cb 0%, #2575fc 100%);
    }
    .credit {
      margin-top: 28px;
      font-size: 0.8em;
      color: #222;
      opacity: 0.6;
    }
  </style>
  <script>
    function enterChat() {
      var username = document.getElementById("username").value.trim();
      if(!username) {
        alert("Please enter a username.");
        return false;
      }
      localStorage.setItem("chat_username", username);
      window.location.href = "chat.jsp";
      return false;
    }
    window.onload = () => {
      document.getElementById("username").focus();
    }
  </script>
</head>
<body>
  <div class="welcome-box">
    <h1>RAFI Chat</h1>
    <form onsubmit="return enterChat();">
      <label>Enter your username</label>
      <input type="text" id="username" maxlength="20" autocomplete="off" required>
      <br>
      <button type="submit">Enter Chat</button>
    </form>
    <div class="credit">Made with ❤️ for modern chatters</div>
  </div>
</body>
</html>
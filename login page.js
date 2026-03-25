<!DOCTYPE html>
<html>
<head>
  <title>Login - Cohabitation App</title>
  <style>
    body {
      font-family: Arial;
      background-color: #f2f4f7;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .login-box {
      background: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      width: 300px;
    }

    h2 {
      text-align: center;
    }

    input {
      width: 100%;
      padding: 10px;
      margin: 10px 0;
      border-radius: 5px;
      border: 1px solid #ccc;
    }

    button {
      width: 100%;
      padding: 10px;
      background: #4CAF50;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    button:hover {
      background: #45a049;
    }

    .error {
      color: red;
      text-align: center;
    }
  </style>
</head>

<body>

<div class="login-box">
  <h2>Login</h2>

  <input type="email" id="email" placeholder="Enter Email" required>
  <input type="password" id="password" placeholder="Enter Password" required>

  <button onclick="login()">Login</button>

  <p class="error" id="errorMsg"></p>
</div>

<script>
  function login() {
    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    // Dummy validation (replace with backend later)
    if (email === "user@test.com" && password === "1234") {
      alert("Login successful!");
      window.location.href = "home.html"; // redirect
    } else {
      document.getElementById("errorMsg").innerText = "Invalid credentials!";
    }
  }
</script>

</body>
</html>
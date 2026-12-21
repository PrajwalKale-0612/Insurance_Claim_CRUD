<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
	* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #eef2f7;

    display: flex;
    justify-content: center;
    align-items: center;

    min-height: 100vh;
}

.login-container {
    background: white;
    width: 350px;
    padding: 30px;

    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #2456a6;
    margin-bottom: 10px;
}

p {
    text-align: center;
    color: #777;
    font-size: 13px;
    margin-bottom: 25px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    color: #333;
}

input {
    width: 100%;
    padding: 11px;
    margin-bottom: 18px;

    border: 1px solid #ccc;
    border-radius: 5px;
    outline: none;
}

input:focus {
    border-color: #2456a6;
}

button {
    width: 100%;
    padding: 12px;

    background: #2456a6;
    color: white;

    border: none;
    border-radius: 5px;

    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #183f80;
}

.footer {
    margin-top: 20px;
    margin-bottom: 0;
    font-size: 12px;
}

</style>
<body>


<div class="login-container">

    <h2>Admin Login</h2>
    <p>Insurance Claim Management System</p>

    <form action="adminLoginCred" method="post">

        <label>Username</label>
        <input type="text" name="username"
               placeholder="Enter username" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Enter password" required>

        <button type="submit">Login</button>

    </form>

    <p class="footer">Admin Access Only</p>

</div>

</body>
</html>
</body>
</html>
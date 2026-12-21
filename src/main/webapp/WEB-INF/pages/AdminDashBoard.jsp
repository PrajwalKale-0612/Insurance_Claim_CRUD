<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f1f4f9;
}

/* Sidebar */

.sidebar {
    width: 240px;
    height: 100vh;
    background: #17365f;
    position: fixed;
    padding: 25px 15px;
    color: white;
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 5px;
}

.sidebar p {
    text-align: center;
    color: #bdcce0;
    margin-bottom: 35px;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 14px 15px;
    margin-bottom: 8px;
    border-radius: 5px;
}

.sidebar a:hover {
    background: #315b91;
}

/* Main Content */

.main {
    margin-left: 240px;
    padding: 25px;
}

.header {
    background: white;
    padding: 20px;
    border-radius: 8px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
}

.header h2 {
    color: #17365f;
}

.header span {
    color: #555;
}

.main h3 {
    color: #263b57;
    margin-bottom: 20px;
}

/* Dashboard Cards */

.cards {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
}

.card {
    background: white;
    padding: 25px 20px;
    border-radius: 8px;
    border-left: 5px solid;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
}

.card h3 {
    font-size: 15px;
    color: #666;
    margin-bottom: 15px;
}

.card h1 {
    font-size: 30px;
}

.total {
    border-color: #2456a6;
}

.total h1 {
    color: #2456a6;
}

.pending {
    border-color: #e5a329;
}

.pending h1 {
    color: #e5a329;
}

.approved {
    border-color: #198754;
}

.approved h1 {
    color: #198754;
}

.rejected {
    border-color: #dc3545;
}

.rejected h1 {
    color: #dc3545;
}



.btn {
    display: inline-block;
    background: #2456a6;
    color: white;
    text-decoration: none;
    padding: 12px 20px;
    border-radius: 5px;
    margin-right: 10px;
}

.btn:hover {
    background: #17365f;
}



/* Responsive */

@media (max-width: 900px) {
    .cards {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 600px) {
    .sidebar {
        width: 150px;
    }

    .main {
        margin-left: 150px;
        padding: 12px;
    }

    .cards {
        grid-template-columns: 1fr;
    }

    .header {
        flex-direction: column;
        gap: 10px;
    }
}


</style>
<body>

<div class="sidebar">

    <h2>Insurance</h2>
    <p>Admin Panel</p>
    <a href="dashboard">Dashboard</a>
    <a href="add-claim">Add New Claim</a>
    <a href="view-claims">View All Claims</a>
    <a href="searchData">Search Claim</a>
    <a href="logout">Logout</a>

</div>

<div class="main">

    <div class="header">
        <h2>Admin Dashboard</h2>
        <span>Welcome, <i style="color:green">Admin!</i></span>
    </div>

    <h3>Dashboard Overview</h3>

    <div class="cards">

        <div class="card total">
            <h3>Total Claims</h3>
            <h1>${total}</h1>
        </div>

        <div class="card pending">
            <h3>Pending Claims</h3>
            <h1>${pendingCount}</h1>
        </div>

        <div class="card approved">
            <h3>Approved Claims</h3>
            <h1>${approvedCount}</h1>
        </div>

        <div class="card rejected">
            <h3>Rejected Claims</h3>
            <h1>${rejectedCount}</h1>
        </div>

    </div>

</div>

</body>
</html>
	

</body>
</html>
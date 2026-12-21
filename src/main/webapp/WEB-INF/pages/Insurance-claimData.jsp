
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Insurance Claims</title>
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    background-color: #f5f7fa;
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 1200px;
    margin: 30px auto;
}

h2 {
    text-align: center;
    color: #34495e;
    margin-bottom: 25px;
    font-weight: 600;
}

.table-box {
    background-color: #ffffff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.07);
}

table {
    width: 100%;
    table-layout: fixed;
    border-collapse: collapse;
}

th, td {
    text-align: center;
    vertical-align: middle;
    padding: 11px 6px;
    font-size: 13px;
    overflow-wrap: anywhere;
}

th {
    background-color: #e9eef5 !important;
    color: #34495e !important;
    font-weight: 600;
    white-space: normal;
}

td {
    background-color: #ffffff;
    color: #444444;
}

.table-hover tbody tr:hover {
    background-color: #f5f8fc;
}

/* Edit and Delete buttons in one line */
.action-btn {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 6px;
    flex-wrap: nowrap;
    white-space: nowrap;
}

.action-btn .btn {
    padding: 5px 9px;
    font-size: 12px;
    white-space: nowrap;
    margin: 0;
}

.btn-warning {
    background-color: #f0c75e;
    border-color: #f0c75e;
    color: #333333;
}

.btn-warning:hover {
    background-color: #e3b844;
    border-color: #e3b844;
}

.btn-danger {
    background-color: #dc6b6b;
    border-color: #dc6b6b;
}

.btn-danger:hover {
    background-color: #c65353;
    border-color: #c65353;
}

.search-box 
{
    display: flex;
    width: 400px;
   	margin-bottom:10px;
    gap: 5px;
}

.search-box input 
{
    flex: 1;
    width: auto;
    padding: 8px;
}

.search-box button {
    width: 80px;
    margin-top: 0;
    background-color: green;
    border-radius:5px;
}

button:hover {
    background-color: #365b80;
    border:none;
}
</style>
</head>

<body>

<div class="container">

    <h2>Insurance Claims Details</h2>
    
    <div class="search-box">

	    <input type="text" name="search" id="search"
	        placeholder="Search Data">
	    <button type="submit">Search</button>
	</div>
    

    <div class="table-box" >

        <div class="mb-3 d-flex gap-2">

            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-secondary btn-sm">
                Back
            </a>

            <a href="${pageContext.request.contextPath}/add-claim"
               class="btn btn-primary btn-sm">
                Add Claim
            </a>

        </div>

        <table id="InsuranceID" class="table table-bordered table-hover" >

            <thead>
                <tr>
                    <th>Claim ID</th>
                    <th>Policy Number</th>
                    <th>Customer Name</th>
                    <th>Claim Type</th>
                    <th>Claim Amount</th>
                    <th>Incident Date</th>
                    <th>Description</th>
                    <th>Claim Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="ins" items="${temp}">

                    <tr>

                        <td>${ins.claim_id}</td>
                        <td>${ins.policy_number}</td>
                        <td>${ins.customer_name}</td>
                        <td>${ins.claim_type}</td>
                        <td>${ins.claim_amount}</td>
                        <td>${ins.incident_date}</td>
                        <td>${ins.description}</td>
                        <td>${ins.claim_status}</td>

                        <td>
                            <div class="action-btn">

                                <a href="edit-claim/${ins.claim_id}"
                                   class="btn btn-outline-warning btn-sm">
                                    <i class="fa-solid fa-pen-to-square"></i>
                                </a>

                                <a href="delete-claim/${ins.claim_id}"
                                   class="btn btn-outline-danger btn-sm">
                                    <i class="fa-solid fa-trash"></i>
                                </a>

                            </div>
                        </td>

                    </tr>

                </c:forEach>

                <c:if test="${empty temp}">
                    <tr>
                        <td colspan="9" class="text-center text-danger">
                            No Insurance Claims Found
                        </td>
                    </tr>
                </c:if>

            </tbody>

        </table>

    </div>

</div>
<script>
    document.getElementById("search").addEventListener("keyup", function() {

    let value = this.value.toLowerCase();

    let rows = document.querySelectorAll("#InsuranceID tr");

    rows.forEach(function(row, index) {

        if(index == 0) return;

        row.style.display = row.innerText.toLowerCase().includes(value)
            ? ""
            : "none";
    });

});
    
</script>
</body>
</html>
```
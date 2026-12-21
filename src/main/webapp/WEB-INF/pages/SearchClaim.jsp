
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Claim</title>
</head>
<style>

<style>
body {
    font-family: Arial;
    background-color: #f5f5f5;
}

.container {
    width: 90%;
    margin: 30px auto;
    padding: 20px;
    background-color: white;
}

h2 {
    text-align: center;
    color: #333;
}

.mb-3 {
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 5px;
}

.form-control,
.form-select {
    width: 100%;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

.btn {
    padding: 8px 15px;
    border: none;
    border-radius: 4px;
    text-decoration: none;
    cursor: pointer;
}

.btn-primary {
    background-color: #007bff;
    color: white;
}

.btn-secondary {
    background-color: #6c757d;
    color: white;
}

.result-box {
    margin-top: 25px;
}

.table {
    width: 100%;
    border-collapse: collapse;
}

.table th,
.table td {
    padding: 10px;
    border: 1px solid #ccc;
    text-align: center;
}

.table th {
    background-color: #eee;
}

.alert {
    padding: 10px;
    margin-top: 15px;
}

.alert-danger {
    background-color: #f8d7da;
    color: #842029;
}

.alert-warning {
    background-color: #fff3cd;
    color: #664d03;
}
</style>
<body>

<div class="container mt-4">

    <h2>Search Insurance Claim</h2>

    <!-- Search Form: Always Visible -->
    <form action="search-claim"
          method="post">

        <div class="mb-3">
            <label>Search By</label>

            <select name="searchBy" class="form-select" required>
                <option value="">Select Search Type</option>
                <option value="claim_id">Claim ID</option>
                <option value="policy_number">Policy Number</option>
                <option value="customer_name">Customer Name</option>
                <option value="claim_status">Claim Status</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Search Value</label>

            <input type="text"
                   name="searchValue"
                   class="form-control"
                   placeholder="Enter Search Value"
                   required>
        </div>

        <button type="submit" class="btn btn-primary">Search</button>

        <a href="dashboard"
           class="btn btn-secondary">Back</a>

    </form>

</body>
</html>

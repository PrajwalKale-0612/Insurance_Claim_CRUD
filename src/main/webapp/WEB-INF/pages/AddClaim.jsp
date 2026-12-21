
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Insurance Claim</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

<style>

* {
    box-sizing: border-box;
}

body {
    background: #f2f5fa;
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}

.container {
    max-width: 850px;
    margin: 30px auto;
    padding: 0 15px;
}

.form-box {
    background: white;
    padding: 28px 40px;
    border-radius: 10px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.10);
}

h2 {
    text-align: center;
    color: #173b68;
    font-weight: bold;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: gray;
    margin-bottom: 25px;
    font-size: 14px;
}

label {
    display: block;
    font-weight: 600;
    font-size: 14px;
    margin-bottom: 7px;
    color: #333;
}

.form-control,
.form-select {
    width: 100%;
    height: 43px;
    padding: 9px 12px;
    border: 1px solid #ced4da;
    border-radius: 6px;
    font-size: 14px;
}

textarea.form-control {
    height: 85px;
    resize: vertical;
}

.form-control:focus,
.form-select:focus {
    border-color: #2878c7;
    box-shadow: 0 0 0 3px rgba(40,120,199,0.12);
}

.mb-3 {
    margin-bottom: 17px !important;
}

.button-area {
    text-align: center;
    margin-top: 22px;
}

.btn {
    min-width: 140px;
    padding: 10px 20px;
    border-radius: 6px;
    font-weight: 600;
    margin: 0 5px;
}

.btn-primary {
    background: #173b68;
    border-color: #173b68;
}

.btn-primary:hover {
    background: #0f2b4e;
    border-color: #0f2b4e;
}

.btn-secondary {
    background: #6c757d;
}

@media(max-width: 600px) {

    .container {
        margin: 15px auto;
    }

    .form-box {
        padding: 22px 18px;
    }

    h2 {
        font-size: 23px;
    }

    .button-area .btn {
        width: 100%;
        margin: 5px 0;
    }
}

</style>
</head>

<body>

<div class="container">

    <div class="form-box">

        <h2>Add Insurance Claim</h2>
        <p class="subtitle">Enter Insurance Claim Details</p>

        <form action="saveData" method="post">

            <!-- Policy Number and Customer Name -->
            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Policy Number</label>
                    <input type="text"
                           name="policy_number"
                           class="form-control"
                           placeholder="Enter Policy Number"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Customer Name</label>
                    <input type="text"
                           name="customer_name"
                           class="form-control"
                           placeholder="Enter Customer Name"
                           required>
                </div>

            </div>

            <!-- Claim Type and Claim Amount -->
            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Claim Type</label>
                    <select name="claim_type"
                            class="form-select" required>

                        <option value="">Select Claim Type</option>
                        <option value="Accident">Accident</option>
                        <option value="Health">Health</option>
                        <option value="Vehicle">Vehicle</option>
                        <option value="Property">Property</option>
                        <option value="Other">Other</option>

                    </select>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Claim Amount</label>
                    <input type="number"
                           name="claim_amount"
                           class="form-control"
                           placeholder="Enter Claim Amount"
                           min="0.01"
                           step="0.01"
                           required>
                </div>

            </div>

            <!-- Incident Date and Claim Status -->
            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Incident Date</label>
                    <input type="date"
                           name="incident_date"
                           class="form-control"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Claim Status</label>
                    <select name="claim_status"
                            class="form-select">

                        <option value="Pending" selected>Pending</option>
                        <option value="Under Review">Under Review</option>
                        <option value="Approved">Approved</option>
                        <option value="Rejected">Rejected</option>

                    </select>
                </div>

            </div>

            <!-- Description -->
            <div class="mb-3">
                <label>Claim Description</label>
                <textarea name="description"
                          class="form-control"
                          placeholder="Enter Claim Description"
                          required></textarea>
            </div>

            <!-- Buttons -->
            <div class="button-area">

                <button type="submit" class="btn btn-primary">
                    Submit Claim
                </button>

                <a href="${pageContext.request.contextPath}/claims"
                   class="btn btn-secondary">
                    Back
                </a>

            </div>

        </form>

    </div>

</div>

</body>
</html>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Insurance Claim</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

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

        <h2>Update Insurance Claim</h2>
        <p class="subtitle">Update Insurance Claim Details</p>

        <form action="/InsuranceClaimCRUD/saveUpdateData" method="post">

            <input type="hidden"
                   name="claim_id"
                   value="${temp.claim_id}">

            <!-- Policy Number and Customer Name -->

            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Policy Number</label>

                    <input type="text"
                           name="policy_number"
                           class="form-control"
                           placeholder="Enter Policy Number"
                           value="${temp.policy_number}"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Customer Name</label>

                    <input type="text"
                           name="customer_name"
                           class="form-control"
                           placeholder="Enter Customer Name"
                           value="${temp.customer_name}"
                           required>
                </div>

            </div>

            <!-- Claim Type and Claim Amount -->

            <div class="row">

                <div class="col-md-6 mb-3">
                    <label>Claim Type</label>

                    <select name="claim_type"
                            class="form-select" required>

                        <option value="Accident"
                            ${temp.claim_type == 'Accident' ? 'selected' : ''}>
                            Accident
                        </option>

                        <option value="Health"
                            ${temp.claim_type == 'Health' ? 'selected' : ''}>
                            Health
                        </option>

                        <option value="Vehicle"
                            ${temp.claim_type == 'Vehicle' ? 'selected' : ''}>
                            Vehicle
                        </option>

                        <option value="Property"
                            ${temp.claim_type == 'Property' ? 'selected' : ''}>
                            Property
                        </option>

                        <option value="Other"
                            ${temp.claim_type == 'Other' ? 'selected' : ''}>
                            Other
                        </option>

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
                           value="${temp.claim_amount}"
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
                           value="${temp.incident_date}"
                           required>
                </div>

                <div class="col-md-6 mb-3">
                    <label>Claim Status</label>

                    <select name="claim_status"
                            class="form-select" required>

                        <option value="Pending"
                            ${temp.claim_status == 'Pending' ? 'selected' : ''}>
                            Pending
                        </option>

                        <option value="Under Review"
                            ${temp.claim_status == 'Under Review' ? 'selected' : ''}>
                            Under Review
                        </option>

                        <option value="Approved"
                            ${temp.claim_status == 'Approved' ? 'selected' : ''}>
                            Approved
                        </option>

                        <option value="Rejected"
                            ${temp.claim_status == 'Rejected' ? 'selected' : ''}>
                            Rejected
                        </option>

                    </select>
                </div>

            </div>

            <!-- Description -->

            <div class="mb-3">
                <label>Claim Description</label>

                <textarea name="description"
                          class="form-control"
                          placeholder="Enter Claim Description"
                          required>${temp.description}</textarea>
            </div>

            <!-- Buttons -->

            <div class="button-area">

                <button type="submit" class="btn btn-primary">
                    Update Claim
                </button>

                <a href="${pageContext.request.contextPath}/view-claims"
                   class="btn btn-secondary">
                    Back
                </a>

            </div>

        </form>

    </div>

</div>

</body>
</html>
```
<%-- 
    Document   : counterDashboard
    Created on : Mar 30, 2026, 3:27:13 PM
    Author     : Soh
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Counter Staff Dashboard</title>
    <style>
    body {
                font-family: Arial;
                background-color: #f4f6f9;
                margin: 0;
                padding: 0;
            }

            .container {
                width: 70%;
                margin: 40px auto;
                background: white;
                padding: 30px;
                text-align: center;
            }

            h1 {
                color: #333;
            }

            p {
                color: #666;
            }

            .menu a { <%--every link looks like button--%>
                display: block;<%--one link per line--%>
                width: 60%;
                margin: 12px auto;<%--space between button--%>
                padding: 12px;
                background-color: #2d89ef;
                color: white;
                text-decoration: none;
            }

            .menu a:hover {
                background-color: #1b5fbf;
            }
    </style>
</head>
<body>
    <div class="container">
        <h1>Counter Staff Dashboard</h1>
        <p>Welcome, Counter Staff! Please choose a function below:</p>

        <div class="menu">
            <%-- link to another page --%>
            <a href="editCounterProfile.jsp">Edit Counter Profile</a>
            <a href="registerCustomer.jsp">Register Customer</a>
            <a href="searchCustomer.jsp">Search Customer</a>
            <a href="updateCustomer.jsp">Update Customer</a>
            <a href="deleteCustomer.jsp">Delete Customer</a>
            <a href="bookAppointment.jsp">Book Appointment</a>
            <a href="assignTechnician.jsp">Assign Technician</a>
            <a href="payment.jsp">Payment</a>
            <a href="generateReceipt.jsp">Generate Receipt</a>
            <a href="serviceHistory.jsp">Service History</a>
            <a href="writeComment.jsp">Write Comment</a>
            <a href="index.jsp">Log Out</a>
        </div>
    </div>
    <br>
</body>
</html>
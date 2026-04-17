<%-- 
    Document   : customerDashboard
    Created on : Apr 5, 2026, 3:35:23 PM
    Author     : Soh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Dashboard</title>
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
            <h1>Customer Dashboard</h1>
            <p>Welcome, Customer! Please choose a function below:</p>
        
            <div class="menu">
                <%--front is website link, behind is hyperlink text--%>
                <a href="editCustomerProfile.jsp">Edit Profile</a>
                <a href="viewServices.jsp">View Services</a>
                <a href="serviceHistory.jsp">Service History</a>
                <a href="paymentHistory.jsp">Payment History</a>
                <a href="viewTechnicianFeedback.jsp">View Technician Feedback</a>
                <a href="writeComment.jsp">Write Comment</a>
                <a href="index.jsp">Log Out</a>
            </div>
        </div>
        
        <br>
    </body>
</html>

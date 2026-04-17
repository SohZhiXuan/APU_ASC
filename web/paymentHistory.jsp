<%-- 
    Document   : paymentHistory
    Created on : Apr 5, 2026, 2:40:23 PM
    Author     : Soh
--%>
<%--This page show payment history record to customer --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Payment History</title>
        <style>
            body { font-family: Arial; background-color: #f4f6f9; }

            .container {
                width: 70%;
                margin: 40px auto;
                background: white;
                padding: 20px;
            }

            h1 { text-align: center; }

            td { padding: 10px; }

            input[type="text"],
            input[type="password"],
            input[type="email"] {
                width: 100%;
                padding: 8px;
                margin: 5px 0;
            }

            input[type="submit"],
            input[type="reset"] {
                background-color: #2d89ef;
                color: white;
                border: none;
                padding: 8px 15px;
                margin-top: 10px;
                cursor: pointer;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            th {
                background-color: #2d89ef;
                color: white;
            }

            th, td {
                border: 1px solid #ccc;
                text-align: center;
                padding: 10px;
            }

            tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            a {
                display: block;
                margin-top: 20px;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Customer Payment History</h1>
        
            <table border="1" cellpadding="10">
                <tr>
                    <th>Payment ID</th>
                    <th>Appointment ID</th>
                    <th>Service Name</th>
                    <th>Amount (RM)</th>
                    <th>Payment Date</th>
                    <th>Status</th>
                </tr>
                <%--Content in database(manually insert data)--%>
                <%
                    String[][] paymentHistory={
                        {"P001","A001","Normal Service","100","2026-03-10","Paid"},
                        {"P002","A002","Major Service","250","2026-03-15","Paid"},
                        {"P003","A003","Normal Service","100","2026-03-20","Paid"},
                        {"P004","A004","Major Service","250","2026-03-25","Pending"},
                        {"P005","A005","Normal Service","100","2026-03-30","Pending"}
                    };

                    for(int i=0; i < paymentHistory.length; i++){
                %>
                <%--Display detail using 2D array and display dynamically in table using loop --%>
                <tr>
                    <td><%= paymentHistory[i][0] %></td>
                    <td><%= paymentHistory[i][1] %></td>
                    <td><%= paymentHistory[i][2] %></td>
                    <td><%= paymentHistory[i][3] %></td>
                    <td><%= paymentHistory[i][4] %></td>
                    <td><%= paymentHistory[i][5] %></td>
                </tr>
                <%
                    }
                %>
            </table>
            <br>

            <a href="customerDashboard.jsp">Back to Dashboard</a>
        </div>
        
    </body>
</html>

<%-- 
    Document   : viewTechnicianFeedback
    Created on : Apr 5, 2026, 3:25:58 PM
    Author     : Soh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Technician Feedback</title>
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
            <h1>Technician Feedback</h1>
            <table border="1" cellpadding="10">
                <tr>
                    <th>Feedback ID</th>
                    <th>Appointment ID</th>
                    <th>Technician Name</th>
                    <th>Service Name</th>
                    <th>Feedback</th>
                    <th>Date</th>
                </tr>

                <%
                    String[][] feedbackHistory = {
                        {"F001", "A001", "John Tan", "Normal Service", "Engine oil changed successfully. Vehicle condition is good.", "2026-03-10"},
                        {"F002", "A002", "David Lee", "Major Service", "Brake pads slightly worn. Recommend replacement soon.", "2026-03-15"},
                        {"F003", "A003", "Kevin Lim", "Normal Service", "Brake system checked and serviced. Performance improved.", "2026-03-20"},
                        {"F004", "A004", "Jason Wong", "Major Service", "Tyre alignment completed. Steering is now balanced.", "2026-03-25"},
                        {"F005", "A005", "Michael Ong", "Major Service", "Battery replaced successfully. Electrical system normal.", "2026-03-30"}
                    };

                    for(int i=0; i<feedbackHistory.length;i++){
                %>
                <tr>
                    <td><%= feedbackHistory[i][0] %></td>
                    <td><%= feedbackHistory[i][1] %></td>
                    <td><%= feedbackHistory[i][2] %></td>
                    <td><%= feedbackHistory[i][3] %></td>
                    <td><%= feedbackHistory[i][4] %></td>
                    <td><%= feedbackHistory[i][5] %></td>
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

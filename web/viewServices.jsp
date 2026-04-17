<%-- 
    Document   : viewServices
    Created on : Apr 4, 2026, 10:14:59 PM
    Author     : Soh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Services</title>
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
            <h1>Available Car Services</h1>
            <table border="1" cellpadding="10">
                <tr>
                    <th>Service ID</th>
                    <th>Service Name</th>
                    <th>Description</th>
                    <th>Price(RM)</th>
                </tr>
                <%
                    String[][] services = {
                        {"S001", "Normal Service", "Basic vehicle inspection and engine oil change", "100"},
                        {"S002", "Major Service", "Full car inspection, oil change, and parts checking", "250"}
                    };

                    for(int i = 0; i < services.length; i++){

                %>
                <tr>
                    <td><%= services[i][0] %></td>
                    <td><%= services[i][1] %></td>
                    <td><%= services[i][2] %></td>
                    <td><%= services[i][3] %></td>
                </tr>
                <%
                    }
                %>
            </table>

            <br>
            <%--later change to customerDashboard when customerDashboard is created--%>
            <a href="customerDashboard.jsp">Back to Dashboard</a>
        </div>

    </body>
</html>

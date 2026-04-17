<%-- 
    Document   : serviceHistory
    Created on : Mar 30, 2026, 2:25:17 PM
    Author     : Soh
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Service History</title>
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
        <h1>Service History</h1>

        <table border="1">
            <tr>
                <th>Appointment ID</th>
                <th>Service Type</th>
                <th>Date</th>
                <th>Status</th>
                <th>Technician</th>
            </tr>

        <%
            String[][] history = {
                {"A001", "Normal Service", "2026-03-25", "Completed", "John"},////Simulate data(without database version)
                {"A002", "Major Service", "2026-03-26", "Assigned", "Mike"}
            };

            for (int i = 0; i < history.length; i++) {
        %>
            <tr>
                <td><%= history[i][0] %></td>
                <td><%= history[i][1] %></td>
                <td><%= history[i][2] %></td>
                <td style="color:<%= history[i][3].equals("Completed") ? "green" : "orange" %>;">
                    <%= history[i][3] %>
                </td>
                <td><%= history[i][4] %></td>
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
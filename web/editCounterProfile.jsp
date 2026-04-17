<%-- 
    Document   : editCounterProfile
    Created on : Apr 4, 2026, 9:56:05 AM
    Author     : Soh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Counter Profile</title>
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
        <div class="Container">
            <h1>Edit Counter Staff Profile</h1>
            <%--Data goes to EditCounterProfileServlet using POST--%>
            <form action="EditCounterProfileServlet" method="post">
                <table>
                    <tr>
                        <td>Name:</td>
                        <td><input type="text" name="name"></td>
                    </tr>
                    <tr>
                        <td>Phone:</td>
                        <td><input type="text" name="phone"></td>
                    </tr>
                    <tr>
                        <td>Email:</td>
                        <td><input type="text" name="email"></td>
                    </tr>
                    <tr>
                        <td>Password:</td>
                        <td><input type="password" name="password"></td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="submit" value="Update Profile">
                            <input type="reset" value="Clear">
                        </td>
                    </tr>
                </table>
            </form>

            <br>
            <a href="counterDashboard.jsp">Back to Dashboard</a>
        </div>

    </body>
</html>

<%-- 
    Document   : editCustomerProfile
    Created on : Apr 4, 2026, 9:02:27 PM
    Author     : Soh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Customer Profile</title>
        <style>
            body {
                font-family: Arial;
                background-color: #f4f6f9;
            }

            .container{
                width:70%;
                margin: 40px auto;
                background:white;
                padding: 20px;
            }
            
            h1 {
                <%--Title at center--%>
                text-align: center;
            }
            
            input[type="text"],
            input[type="password"],
            input[type="email"] {
                width: 100%;<%--input fill the space --%>
                padding: 8px;<%--easier to type--%>
                margin: 5px 0;<%--spacing between fields--%>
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
            
            td{
                padding: 10px;<%--clean spacing--%>
            }
            
            a{
                display: block;
                margin-top: 20px;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Edit Customer Profile</h1>
        <form action="EditCustomerProfileServlet" method="post">
            <table>
                <%--tr = Table row--%>
                <tr>
                    <td>Customer ID:</td>
                    <td><input type="text" name="customerId"></td>
                </tr>
                <tr>
                    <td>Name:</td>
                    <td><input type="text" name="name"</td>
                </tr>
                <tr>
                    <td>Phone:</td>
                    <td><input type="text" name="phone"</td>
                </tr>
                <tr>
                    <td>Email:</td>
                    <td><input type="text" name="email"</td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><input type="text" name="password"</td>
                </tr>
                <tr>
                    <%--One cell use two column spaces(one bigger cell)--%>
                    <td colspan="2">
                        <%--Send data to servlet--%>
                        <input type="submit" value="Update Profile">
                        <%--Clear all input fields--%>
                        <input type="reset" value="Clear">
                    </td>
                </tr>
            </table>
        </form>
        <br>
        <a href="customerDashboard.jsp">Back to Dashboard</a>
        </div>
        
    </body>
</html>

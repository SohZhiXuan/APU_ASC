/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "RegisterCustomerServlet", urlPatterns = {"/RegisterCustomerServlet"})
public class RegisterCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String customerName = request.getParameter("customerName");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String gender = request.getParameter("gender");
        String phoneNumber = request.getParameter("phoneNumber");
        String icNumber = request.getParameter("icNumber");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        
        out.println("<html>");
        out.println("<head><title>Register Customer Result</title></head>");
        out.println("<body>");

        if (customerName == null || customerName.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || confirmPassword == null || confirmPassword.trim().isEmpty()
                || gender == null || gender.trim().isEmpty()
                || phoneNumber == null || phoneNumber.trim().isEmpty()
                || icNumber == null || icNumber.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || address == null || address.trim().isEmpty()) {

            out.println("<h3 style='color:red;'>Error: All fields are required.</h3>");
            out.println("<a href='registerCustomer.jsp'>Back</a>");

        } else if (!password.equals(confirmPassword)) {

            out.println("<h3 style='color:red;'>Error: Password and Confirm Password do not match.</h3>");
            out.println("<a href='registerCustomer.jsp'>Back</a>");

        } else{
            Connection conn = null;
            PreparedStatement ps = null;
            try{
                conn = DBConnection.getConnection();
                String sql = "INSERT INTO customer (customer_name, password, gender, phone_number, ic_number, email, address) VALUES(?,?,?,?,?,?,?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, customerName);
                ps.setString(2, password);
                ps.setString(3, gender);
                ps.setString(4, phoneNumber);
                ps.setString(5, icNumber);
                ps.setString(6, email);
                ps.setString(7, address);
                
                int rows = ps.executeUpdate();
                if(rows>0){
                    out.println("<h3 style='color:green;'>Customer registered successfully!</h3>");
                    out.println("Name: " + customerName + "<br>");
                    out.println("Gender: " + gender + "<br>");
                    out.println("Phone Number: " + phoneNumber + "<br>");
                    out.println("IC Number: " + icNumber + "<br>");
                    out.println("Email: " + email + "<br>");
                    out.println("Address: " + address + "<br>");
                }else{
                    out.println("<h3 style='color:red;'>Failed to register customer.</h3>");
                }
                
                out.println("<br><a href='registerCustomer.jsp'>Register Another Customer</a>");
                out.println("<br><a href='counterDashboard.jsp'>Back to Dashboard</a>");
            }catch(Exception e){
                out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
                out.println("<a href='registerCustomer.jsp'>Back</a>");
            }finally{
                try{
                    if(ps != null) ps.close();
                    if(conn != null) conn.close();
                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        }
        out.println("</body>");
        out.println("</html>");
    }
}
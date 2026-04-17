/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 *
 * @author Soh
 */
@WebServlet(name = "UpdateCustomerServlet", urlPatterns = {"/UpdateCustomerServlet"})
public class UpdateCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        //Servlet reads each field using request.getParameter
        String customerId = request.getParameter("customerId");
        String customerName = request.getParameter("customerName");
        String phoneNumber = request.getParameter("phoneNumber");
        String email = request.getParameter("email");
        
        out.println("<html><body>");
        out.println("<h2>Update Customer Result</h2>");
        //Business logic check if any value is empty or null
        if(customerId == null || customerId.trim().isEmpty() || customerName == null || customerName.trim().isEmpty() || phoneNumber == null || phoneNumber.trim().isEmpty() || email == null || email.trim().isEmpty()){
            out.println("<h3 style='color:red;'>All fields are required!</h3>");
        }else{
            out.println("<h3 style='color:green;'>Customer information updated successfully!</h3>");
            out.println("Customer ID: " + customerId + "<br>");
            out.println("Updated Name: " + customerName + "<br>");
            out.println("Updated Phone Number: " + phoneNumber + "<br>");
            out.println("Updated Email: " + email + "<br>");
        }
        //Update customer information if validation success
        out.println("<br><a href='updateCustomer.jsp'>Back to Update Customer</a>");
        out.println("</body></html>");
    }


}

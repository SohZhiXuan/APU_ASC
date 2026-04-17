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
@WebServlet(name = "DeleteCustomerServlet", urlPatterns = {"/DeleteCustomerServlet"})
public class DeleteCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String customerId = request.getParameter("customerId");
        out.println("<html><body>");
        out.println("<h2>Delete Customer Result</h2>");
        
        if(customerId == null || customerId.trim().isEmpty()){
            out.println("<h3 style='color:red;'>Customer ID is required!</h3>");
        }else{
            out.println("<h3 style='color:green;'>Customer deleted successfully!</h3>");
            out.println("Deleted Customer ID: " + customerId + "<br>");
        }
        
        out.println("<br><a href='deleteCustomer.jsp'>Back to Delete Customer</a>");
        out.println("</body></html>");
        
    }


}

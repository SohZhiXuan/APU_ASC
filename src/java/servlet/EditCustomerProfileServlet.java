/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Soh
 */
@WebServlet(name = "EditCustomerProfileServlet", urlPatterns = {"/EditCustomerProfileServlet"})
public class EditCustomerProfileServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String customerId = request.getParameter("customerId");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        try(PrintWriter out = response.getWriter()){
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Edit Customer Profile Result</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Edit Customer Profile Result</h1>");
            
            if(customerId == null || customerId.trim().isEmpty()){
                out.println("<h3 style='color:red;'>Error: Customer ID is required.</h3>");
            }else if(name == null || name.trim().isEmpty()){
                out.println("<h3 style='color:red;'>Error: Name is required.</h3>");
            }else if(phone == null || phone.trim().isEmpty()){
                out.println("<h3 style='color:red;'>Error: Phone is required.</h3>");
            }else if(email == null || email.trim().isEmpty()){
                out.println("<h3 style='color:red;'>Error: Email is required.</h3>");
            }else if(password == null || password.trim().isEmpty()){
                out.println("<h3 style='color:red;'>Error: Password is required.</h3>");
            }else{
                out.println("<h3 style='color:green;'>Customer profile updated successfully!</h3>");
                //<p> = paragraph
                out.println("<p><strong>Customer ID:</strong> " + customerId + "</p>");
                out.println("<p><strong>Name:</strong> " + name + "</p>");
                out.println("<p><strong>Phone:</strong> " + phone + "</p>");
                out.println("<p><strong>Email:</strong> " + email + "</p>");
                out.println("<p><strong>Password:</strong> " + password + "</p>");
            }
            //<br> = line break, a = link, href = where to go
            out.println("<br><a href='editCustomerProfile.jsp'>Back to Edit Profile</a>");
            out.println("<br><a href='customerDashboard.jsp'>Back to Dashboard</a>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    
    //When user opens page(typing URL/click hyperlink)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        processRequest(request, response);
    }
    
    //When user submit form
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        processRequest(request, response);
    }
    
    //return servlet description
    @Override
    public String getServletInfo(){
        return "Edit Customer Profile Servlet";
    }

}

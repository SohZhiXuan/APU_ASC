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
@WebServlet(name = "SearchCustomerServlet", urlPatterns = {"/SearchCustomerServlet"})
public class SearchCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        //Read what user types in search box
        String searchKeyword = request.getParameter("searchKeyword");
        //Sample customer data(before integrated with database)
        String[][] customers = {
            {"C001", "Ali", "0123456789", "ali@gmail.com"},
            {"C002", "Siti", "0139876543", "siti@gmail.com"},
            {"C003", "John", "0141122334", "john@gmail.com"}
        };
        
        out.println("<html><body>");
        out.println("<h2>Search Customer Result</h2>");
        
        //if user types nothing, show error. trim = remove extra space
        if(searchKeyword == null || searchKeyword.trim().isEmpty()){
            out.println("<h3 style='color:red;'>Please enter customer ID or name!</h3>");
        }else{
            boolean found = false;
            //check every customer one by one
            for(int i=0; i<customers.length;i++){
                //compare customer ID or customer name. equalsIgnoreCase = ali, Ali, ALI are same
                if(customers[i][0].equalsIgnoreCase(searchKeyword.trim())|| customers[i][1].equalsIgnoreCase(searchKeyword.trim()))
                {
                    found = true;
                    //Print HTML table with customer info
                    out.println("<table border='1'>");
                    out.println("<tr>");
                    out.println("<th>Customer ID</th>");
                    out.println("<th>Customer Name</th>");
                    out.println("<th>Phone Number</th>");
                    out.println("<th>Email</th>");
                    out.println("</tr>");
                    
                    out.println("<tr>");
                    out.println("<td>" + customers[i][0] + "</td>");
                    out.println("<td>" + customers[i][1] + "</td>");
                    out.println("<td>" + customers[i][2] + "</td>");
                    out.println("<td>" + customers[i][3] + "</td>");
                    out.println("</tr>");
                    out.println("</table>");
                }
            }
            if(!found)
            {
                out.println("<h3 style='color:red;'>Customer not found!</h3>");
            }
        }
        out.println("<br><a href='searchCustomer.jsp'>Back to Search Customer</a>");
        out.println("</body></html>");
    }


}

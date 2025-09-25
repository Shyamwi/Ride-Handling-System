package sendPackage;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/LastInsertedPackageServlet")
public class LastInsertedPackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve the last inserted package using the method created earlier
        PackageDetails lastPackage = PackageController.getLastInsertedPackage();
        
        // Set the lastPackage object as a request attribute
        request.setAttribute("lastPackage", lastPackage);
        
        // Forward the request to LastInserte+dPackage.jsp to display the data
        RequestDispatcher dispatcher = request.getRequestDispatcher("Summary.jsp");
        dispatcher.forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}

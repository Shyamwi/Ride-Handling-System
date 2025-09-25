package sendPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/insertServlet")
public class insertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String pickupAddress = request.getParameter("pickupAddress");
		String pickupCity = request.getParameter("pickupCity");
		String toName = request.getParameter("toName");
		String toMobile = request.getParameter("toMobile");
		String destinationAddress = request.getParameter("destinationAddress");
		String mass = request.getParameter("mass");
		
		boolean isTrue;
		
		isTrue = PackageController.insertdata(pickupAddress, pickupCity, toName, toMobile, destinationAddress, mass);
		
		if(isTrue == true) {
			String alertMessage = "Your Shipping Information Saved Successfuly";
			
			response.getWriter().println("<script> alert ('"+alertMessage+"'); window.location.href ='LastInsertedPackageServlet'</script>");//1).insert->done.jsp
			
			/*response.sendRedirect("LastInsertedPackageServlet");//changed
			response.getWriter().println("<script> alert ('"+alertMessage+"'); window.location.href ='GetAllServlet'</script>");//1).insert->done.jsp*/
		}
		else {
				RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
				dis2.forward(request, response);
			}
		}
	}

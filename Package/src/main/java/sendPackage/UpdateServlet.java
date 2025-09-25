package sendPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		String pickupAddress = request.getParameter("pickupAddress");
		String pickupCity = request.getParameter("pickupCity");
		String toName = request.getParameter("toName");
		String toMobile = request.getParameter("toMobile");
		String destinationAddress = request.getParameter("destinationAddress");
		String mass = request.getParameter("mass");
		
		boolean isTrue;
		isTrue = PackageController.updatedata(id, pickupAddress, pickupCity, toName, toMobile, destinationAddress, mass);
		
		if(isTrue == true) {
			List<PackageDetails> PackageDetail =PackageController.getById(id);
			request.setAttribute("PackageDetail", PackageDetail);
			
			String alertMessage = "Your Package Details Update Successful";
			response.getWriter().println("<script> alert ('"+alertMessage+"'); window.location.href ='LastInsertedPackageServlet'</script>");//Changed
			
			/*response.sendRedirect("LastInsertedPackageServlet");
			//response.getWriter().println("<script> alert ('"+alertMessage+"'); window.location.href ='GetAllServlet'</script>");//Changed*/
		}
		else {
				RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
				dis2.forward(request, response);
			}
	}

}

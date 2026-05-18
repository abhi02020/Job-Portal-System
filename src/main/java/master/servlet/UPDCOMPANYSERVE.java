package master.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import master.dao.COMPANYDAO;
import master.dto.COMPANYDTO;

/**
 * Servlet implementation class UPDCOMPANYSERVE
 */
@WebServlet("/UPDCOMPANYSERVE")
public class UPDCOMPANYSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String companyid = request.getParameter("companyid");
		String phno = request.getParameter("phno");
		String email = request.getParameter("email");
		String address = request.getParameter("address");
		COMPANYDTO cdto = new COMPANYDTO();
		cdto.setCompanyid(companyid);
		cdto.setPhno(phno);
		cdto.setEmail(email);
		cdto.setAddress(address);
		COMPANYDAO cdao = new COMPANYDAO();
		cdao.updateData(cdto);
		response.sendRedirect("CompanyReport.jsp");
	}

}

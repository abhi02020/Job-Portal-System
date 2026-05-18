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
 * Servlet implementation class DELCOMPANYSERVE
 */
@WebServlet("/DELCOMPANYSERVE")
public class DELCOMPANYSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String companyid = request.getParameter("companyid");
		COMPANYDTO cdto = new COMPANYDTO();
		cdto.setCompanyid(companyid);
		COMPANYDAO fdao = new COMPANYDAO();
		fdao.deleteData(cdto);
		response.sendRedirect("CompanyReport.jsp");
	}

}

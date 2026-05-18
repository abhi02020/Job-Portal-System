package master.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import master.dao.JOBDAO;
import master.dto.JOBDTO;

/**
 * Servlet implementation class SEARCHJOBSERVE
 */
@WebServlet("/SEARCHJOBSERVE")
public class SEARCHJOBSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String domain = request.getParameter("domain");
		JOBDTO jdto = new JOBDTO();
		jdto.setDomain(domain);
		JOBDAO jdao = new JOBDAO();
		jdao.insertData(jdto);
		response.sendRedirect("SEARCHJOB.jsp");
	}

}

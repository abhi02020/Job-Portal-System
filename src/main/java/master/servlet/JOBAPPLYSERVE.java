package master.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import master.dao.JOBAPPLYDAO;
import master.dto.JOBAPPLYDTO;

/**
 * Servlet implementation class JOBAPPLYSERVE
 */
@WebServlet("/JOBAPPLYSERVE")
public class JOBAPPLYSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String uname = request.getParameter("uname");
		String jid = request.getParameter("jid");
		JOBAPPLYDTO jdto = new JOBAPPLYDTO();
		jdto.setUname(uname);
		jdto.setJid(jid);
		JOBAPPLYDAO jdao = new JOBAPPLYDAO();
		jdao.insertData(jdto);
		response.sendRedirect("JOBDETAILS.jsp");
	}

}

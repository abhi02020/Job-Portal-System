package master.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import master.dao.REGISTERDAO;
import master.dto.REGISTERDTO;



/**
 * Servlet implementation class ADDREGISTERSERVE
 */
@WebServlet("/ADDREGISTERSERVE")
public class ADDREGISTERSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String uname = request.getParameter("uname");
		String password = request.getParameter("password");
		String uphno = request.getParameter("uphno");
		String email = request.getParameter("email");
		String domain = request.getParameter("domain");
		String yrexp = request.getParameter("yrexp");
		REGISTERDTO rdto = new REGISTERDTO();
		rdto.setUname(uname);
		rdto.setPassword(password);
		rdto.setUphno(uphno);
		rdto.setEmail(email);
		rdto.setDomain(domain);
		rdto.setYrexp(yrexp);
		REGISTERDAO rdao = new REGISTERDAO();
		rdao.insertData(rdto);
		response.sendRedirect("LOGIN.jsp");
	}

}

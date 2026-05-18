package master.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import master.dao.REGISTERDAO;

/**
 * Servlet implementation class LOGINSERVE
 */
@WebServlet("/LOGINSERVE")
public class LOGINSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String uname = request.getParameter("uname");
		String password = request.getParameter("password");
		REGISTERDAO rdao = new REGISTERDAO();
		boolean flag = rdao.checkLogin(uname, password);
		if(uname.equals("codenest") && password.equals("codenest")) {
			response.sendRedirect("ADMIN.jsp");
		}
		else {
			if(flag==true) {
				response.sendRedirect("CLIENT.jsp");
			}
			else {
				response.sendRedirect("error.jsp");
			}
		}
	}

}

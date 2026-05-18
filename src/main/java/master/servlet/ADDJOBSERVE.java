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
 * Servlet implementation class ADDJOBSERVE
 */
@WebServlet("/ADDJOBSERVE")
public class ADDJOBSERVE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		String jobid = request.getParameter("jobid");
		String jobnm = request.getParameter("jobnm");
		String jobtype = request.getParameter("jobtype");
		String domain = request.getParameter("domain");
		String validupto = request.getParameter("validupto");
		String yrexp = request.getParameter("yrexp");
		String companyid = request.getParameter("companyid");
		JOBDTO jdto = new JOBDTO();
		jdto.setJobid(jobid);
		jdto.setJobnm(jobnm);
		jdto.setJobtype(jobtype);
		jdto.setDomain(domain);
		jdto.setValidupto(validupto);
		jdto.setYrexp(yrexp);
		jdto.setCompanyid(companyid);
		JOBDAO jdao = new JOBDAO();
		jdao.insertData(jdto);
		response.sendRedirect("Job.jsp");
	}

}

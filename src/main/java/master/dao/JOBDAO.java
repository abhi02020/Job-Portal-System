package master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


import master.dto.JOBDTO;
import master.utilities.ConnectionFactory;

public class JOBDAO {
	private Connection cn=null;
	private Statement st=null;
	private PreparedStatement ps=null;
	private ResultSet rs=null;
	//private String select_sql="select * from product order by pname";
	private String insert_sql="insert into job values(?,?,?,?,?,?,?)";
//	private String delete_sql="delete from company where companyid=?";
//	private String update_sql="update company set phno=?, email=?, address=? where companyid=?";
	private String select_sql = "select * from job order by jobid";
	public ResultSet searchFid(String domain) {
		String search_fid_sql = " select * from job where domain='"+ domain+"'";
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			st = cn.createStatement();
			rs = st.executeQuery(search_fid_sql);
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return rs;
	}
	
	public void insertData(JOBDTO jdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(insert_sql);
		 ps.setString(1,jdto.getJobid());
		 ps.setString(2,jdto.getJobnm());
		 ps.setString(3,jdto.getJobtype());
		 ps.setString(4,jdto.getDomain());
		 ps.setString(5,jdto.getValidupto());
		 ps.setString(6,jdto.getYrexp());
		 ps.setString(7,jdto.getCompanyid());
		 ps.executeUpdate();
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
	}
	
	public ResultSet getData()
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			st = cn.createStatement();
			rs = st.executeQuery(select_sql);
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return rs;
	}

}

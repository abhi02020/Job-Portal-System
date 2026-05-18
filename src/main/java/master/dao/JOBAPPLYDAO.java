package master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import master.dto.JOBAPPLYDTO;
import master.utilities.ConnectionFactory;

public class JOBAPPLYDAO {
	private Connection cn=null;
	private Statement st=null;
	private PreparedStatement ps=null;
	private ResultSet rs=null;
	private String insert_sql="insert into jobapply(uname,jid) values(?,?)";
	public ResultSet jobview(String uname) {
		String search_billing = " select * from jobview where uname='"+ uname+"'";
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			st = cn.createStatement();
			rs = st.executeQuery(search_billing);
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return rs;
	}
	
	public void insertData(JOBAPPLYDTO jdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(insert_sql);
		 ps.setString(1,jdto.getUname());
		 ps.setString(2,jdto.getJid());
		 ps.executeUpdate();
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
	}
}

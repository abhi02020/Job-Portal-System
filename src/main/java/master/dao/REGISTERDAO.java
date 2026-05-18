package master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import master.dto.REGISTERDTO;
import master.utilities.ConnectionFactory;

public class REGISTERDAO {
	private Connection cn=null;
	private Statement st=null;
	private PreparedStatement ps=null;
	private ResultSet rs=null;
	
	private String insert_sql="insert into userregister values(?,?,?,?,?,?)";
	public boolean checkLogin(String uname , String password) {
		boolean flag = false;
		String check_sql = "select * from userregister where uname='"+uname+"' and password='" +password+ "'";
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			st = cn.createStatement();
			rs = st.executeQuery(check_sql);
			if(rs.next()) {
				flag = true;
			}
			
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return flag;
	}
	
	
	public void insertData(REGISTERDTO rdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(insert_sql);
			ps.setString(1,rdto.getUname());
			ps.setString(2,rdto.getPassword());
			ps.setString(3,rdto.getUphno());
			ps.setString(4,rdto.getEmail());
			ps.setString(5,rdto.getDomain());
			ps.setString(6,rdto.getYrexp());
			ps.executeUpdate();
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
	}
}

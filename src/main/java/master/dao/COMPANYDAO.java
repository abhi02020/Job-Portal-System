package master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import master.dto.COMPANYDTO;
import master.utilities.ConnectionFactory;

public class COMPANYDAO {
	private Connection cn=null;
	private Statement st=null;
	private PreparedStatement ps=null;
	private ResultSet rs=null;
	//private String select_sql="select * from product order by pname";
	private String insert_sql="insert into company values(?,?,?,?,?)";
	private String delete_sql="delete from company where companyid=?";
	private String update_sql="update company set phno=?, email=?, address=? where companyid=?";
	private String select_sql = "select * from company order by companyid";
	
	
	public void insertData(COMPANYDTO cdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(insert_sql);
		 ps.setString(1,cdto.getCompanyid());
		 ps.setString(2,cdto.getCompnm());
		 ps.setString(3,cdto.getPhno());
		 ps.setString(4,cdto.getEmail());
		 ps.setString(5,cdto.getAddress());
		 ps.executeUpdate();
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
	}
	public void deleteData(COMPANYDTO cdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(delete_sql);
		 ps.setString(1,cdto.getCompanyid());
		 ps.executeUpdate();
		}
		
		catch(SQLException se)
		{
			se.printStackTrace();
		}
	}
	public void updateData(COMPANYDTO cdto)
	{
		try
		{
			ConnectionFactory con = new ConnectionFactory();
			cn=con.getConn();
			ps=cn.prepareStatement(update_sql);
			ps.setString(1, cdto.getPhno());
			ps.setString(2,cdto.getEmail());
			ps.setString(3,cdto.getAddress());
			ps.setString(4,cdto.getCompanyid());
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

package usersignup;

import java.sql.Connection;

import common.DBConnection;

import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//Insert Data Function
	public static boolean insertdata (String firstName, String lastName, String userName, String email, String phoneNumber, String birthDate, String userRole, String password) {
		
		boolean isSuccess = false;
		
		try {
			//DB Connection Call
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			
			//SQL Query
			String sql = "insert into users values(0,'"+firstName+"','"+lastName+"','"+userName+"','"+email+"','"+phoneNumber+"','"+birthDate+"','"+userRole+"','"+password+"')";
			
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	//Login Validate
	public static List<UserModel> loginValidate (String email, String password){
		
		ArrayList<UserModel> user = new ArrayList<>();
		
	    try {
	    	//DBConnection
	    	con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			
			//SQL Query
			String sql = "select * from users where "+"Email= '"+email+"' and Password= '"+password+"'";
			
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				
				int iduser = rs.getInt(1);
				String FirstName = rs.getString(2);
				String LastName = rs.getString(3);
				String UserName = rs.getString(4);
				String mail = rs.getString(5);
				String PhoneNumber = rs.getString(6);
				String BirthDate = rs.getString(7);
				String UserRole = rs.getString(8);
				String Pass = rs.getString(9);
				
				UserModel U = new UserModel(iduser,FirstName,LastName,UserName,mail,PhoneNumber,BirthDate,UserRole,Pass);
				user.add(U);
			}
	    }catch(Exception e) {
	    	e.printStackTrace();
	    }
	    
	    return user;
	}
	
	//Display User profile function
	public static List<UserModel> userProfile (String Iduser){
		
		int convertedID = Integer.parseInt(Iduser);
		
		ArrayList<UserModel> user = new ArrayList<>();
		
		try {
			//DBConnection
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			
			//SQL Query
			String sql = "select * from users where iduser= '"+convertedID+"' ";
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				
				int iduser = rs.getInt(1);
				String FirstName = rs.getString(2);
				String LastName = rs.getString(3);
				String UserName = rs.getString(4);
				String Email = rs.getString(5);
				String PhoneNumber = rs.getString(6);
				String BirthDate = rs.getString(7);
				String UserRole = rs.getString(8);
				String Password = rs.getString(9);
				
				UserModel U = new UserModel(iduser,FirstName,LastName,UserName,Email,PhoneNumber,BirthDate,UserRole,Password);
				user.add(U);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return user;
	}
	
	
	//User Profile Update
	public static boolean updateProfile(String iduser,String firstName, String lastName, String userName, String email, String phoneNumber, String birthDate, String userRole, String password) {
		
		try {
			//DBConnection
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			
			//SQL Query
			String sql = "update users set FirstName='"+firstName+"',LastName='"+lastName+"',UserName='"+userName+"',Email='"+email+"',PhoneNumber='"+phoneNumber+"',BirthDate='"+birthDate+"', UserRole='"+userRole+"',Password='"+password+"'"
					      +"where iduser='"+iduser+"'";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//GetByID
	public static List<UserModel> getById (String Id){
		
		int convertedID = Integer.parseInt(Id);
		
		ArrayList<UserModel> user = new ArrayList<>();
		
		try {
			//DBConnection
			con =DBConnection.getInstance().getConnection();
			stmt = con.createStatement();	
			
			//SQL Query
			String sql = "select * from users where iduser '"+convertedID+"'";
			
			rs= stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id =rs.getInt(1);
				String firstName = rs.getString(2);
				String lastName = rs.getString(3);
				String userName = rs.getString(4);
				String email = rs.getString(5);
				String phoneNumber = rs.getString(6);
				String birthDate = rs.getString(7);
				String userRole = rs.getString(8);
				String password = rs.getString(9);
				
				UserModel u = new UserModel(id,firstName,lastName,userName,email,phoneNumber,birthDate,userRole,password);
				user.add(u);
				}
			
			}catch(Exception e) {
				e.printStackTrace();
			}
		return user;
		}
	
	
	//Delete User Profile
	public static boolean deleteUserProfile(String id) {
		
		int convID = Integer.parseInt(id);
		
		try {
			//DBConnection
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			
			//SQL Query
			String sql = "delete from users where iduser='"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
				isSuccess =true;
			}
			else {
				isSuccess =false;
			}
			
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	
	// Get all users for admin dashboard
	public static List<UserModel> getAllUsers() {
	    ArrayList<UserModel> users = new ArrayList<>();
	    try {
	        con =DBConnection.getInstance().getConnection();
	        stmt = con.createStatement();
	        String sql = "SELECT * FROM users";
	        rs = stmt.executeQuery(sql);

	        while (rs.next()) {
	            int id = rs.getInt(1);
	            String firstName = rs.getString(2);
	            String lastName = rs.getString(3);
	            String userName = rs.getString(4);
	            String email = rs.getString(5);
	            String phoneNumber = rs.getString(6);
	            String birthDate = rs.getString(7);
	            String userRole = rs.getString(8);
	            String password = rs.getString(9);

	            UserModel u = new UserModel(id, firstName, lastName, userName, email, phoneNumber, birthDate, userRole, password);
	            users.add(u);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return users;
	}



}

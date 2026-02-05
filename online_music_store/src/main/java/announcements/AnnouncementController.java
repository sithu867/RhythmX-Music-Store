package announcements;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import common.DBConnection;
public class AnnouncementController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//Insert Data Function
		public static boolean insertdata (String title, String content, String category, String targetAudience, String releaseDate, String publishedBy, String publisherEmail, String publishDate) {
			
			boolean isSuccess = false;
			
			try {
				//DB Connection Call
				con = DBConnection.getInstance().getConnection();
				stmt = con.createStatement();
				
				//SQL Query
				String sql = "insert into announcements values(0,'"+title+"', '"+content+"', '"+category+"', '"+targetAudience+"', '"+releaseDate+"', '"+publishedBy+"', '"+publisherEmail+"', '"+publishDate+"')";
				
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
		
		
		//Get By ID
		public static List<AnnouncementModel> getById (String Id){
			
			int convertedID = Integer.parseInt(Id);
			
			ArrayList<AnnouncementModel> announcement = new ArrayList<>();
			
			try {
				//DBConnection
				con = DBConnection.getInstance().getConnection();
				stmt = con.createStatement();	
				
				//SQL Query
				String sql = "select * from announcements where anid= '"+convertedID+"'";
				
				rs= stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id =rs.getInt(1);
					String title = rs.getString(2);
					String content = rs.getString(3);
					String category = rs.getString(4);
					String targetAudience = rs.getString(5);
					String releaseDate = rs.getString(6);
					String publishedBy = rs.getString(7);
					String publisherEmail = rs.getString(8);
					String publishDate = rs.getString(9);
					
					AnnouncementModel an = new AnnouncementModel(id,title,content,category,targetAudience,releaseDate,publishedBy,publisherEmail,publishDate);
					announcement.add(an);
					}
				
				}catch(Exception e) {
					e.printStackTrace();
				}
			return announcement;
			
			}
		
		//Get ALL Announcement
		public static List<AnnouncementModel> getAllAnnouncement(){
			
			ArrayList<AnnouncementModel> announcements = new ArrayList<>();
			
			try {
				//DBConnection
				con = DBConnection.getInstance().getConnection();
				stmt = con.createStatement();	
				
				//SQL Query
				String sql = "select * from announcements";
				
				rs= stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id =rs.getInt(1);
					String title = rs.getString(2);
					String content = rs.getString(3);
					String category = rs.getString(4);
					String targetAudience = rs.getString(5);
					String releaseDate = rs.getString(6);
					String publishedBy = rs.getString(7);
					String publisherEmail = rs.getString(8);
					String publishDate = rs.getString(9);
					
					AnnouncementModel an = new AnnouncementModel(id,title,content,category,targetAudience,releaseDate,publishedBy,publisherEmail,publishDate);
					announcements.add(an);
					}
				
				}catch(Exception e) {
					e.printStackTrace();
				}
			return announcements;
		}
		
		//Update data
		public static boolean updateAnnouncement(String id,String title,String content,String category,String targetAudience,String releaseDate,String publishedBy,String publisherEmail,String publishDate) {
			
			try {
				//DBConnection
				con = DBConnection.getInstance().getConnection();
				stmt = con.createStatement();
				
				//SQL Query
				String sql ="update announcements set title='"+title+"',content='"+content+"',category='"+category+"',target_audience='"+targetAudience+"',release_date='"+releaseDate+"',published_by='"+publishedBy+"',"
						+ "publisher_email='"+publisherEmail+"',publish_date='"+publishDate+"'"+"where anid='"+id+"'";
				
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
		
		//Delete Announcement
		public static boolean deleteAnnouncement(String id) {
			
			int convID = Integer.parseInt(id);
			
			try {
				//DBConnection
				con =DBConnection.getInstance().getConnection();
				stmt = con.createStatement();
				
				//SQL Query
				String sql = "delete from announcements where anid='"+convID+"'";
				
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
		
}
package sendPackage;

/*CONTROLLER -> dila
 * DB utill -> Model -> rusiru*/

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class PackageController {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	public static boolean insertdata (String pickupAddress, String pickupCity, String toName, String toMobile, String destinationAddress, String mass) {
		
		boolean isSuccess = false;
		
		try {
			//DB Connection
			con = DBConnection.getConnection();
			stmt  = con.createStatement();
			
			String sql = "insert into packagedetails values(0,'"+pickupAddress+"','"+pickupCity+"','"+toName+"','"+toMobile+"','"+destinationAddress+"','"+mass+"')";
			int rs =stmt.executeUpdate(sql);
			
			if (rs >0) {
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
	////GetByID
	public static List<PackageDetails> getById(String Id){
		
		int convertedID = Integer.parseInt(Id);
		
		ArrayList <PackageDetails> packagedetails = new ArrayList<>();
		
		try {
			con = DBConnection.getConnection();
			stmt  = con.createStatement();
			
			String sql = "select *from packagedetails where id '"+convertedID+"'";
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String pickupAddress = rs.getString(2);
				String pickupCity = rs.getString(3);
				String toName = rs.getString(4);
				String toMobile = rs.getString(5);
				String destinationAddress = rs.getString(6);
				String mass = rs.getString(7);
				
				PackageDetails pk = new PackageDetails(id,pickupAddress,pickupCity,toName,toMobile,destinationAddress,mass);
				packagedetails.add(pk);
				
			}
		}catch(Exception e ){
			e.printStackTrace();
		}
		return packagedetails;
		}
	
		//GetAllData 
		public static List<PackageDetails> getAllPackage(){
			
			ArrayList <PackageDetails> packagedetail = new ArrayList<>();
		
			try {
				con = DBConnection.getConnection();
				stmt  = con.createStatement();
				
				String sql = "select * from packagedetails";
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id = rs.getInt(1);
					String pickupAddress = rs.getString(2);
					String pickupCity = rs.getString(3);
					String toName = rs.getString(4);
					String toMobile = rs.getString(5);
					String destinationAddress = rs.getString(6);
					String mass = rs.getString(7);
					
					PackageDetails pk = new PackageDetails(id,pickupAddress,pickupCity,toName,toMobile,destinationAddress,mass);
					packagedetail.add(pk);
					}
				}catch(Exception e ){
					e.printStackTrace();
				}
				return packagedetail;
		}
	
		//Update data
		public static boolean updatedata(String id,String pickupAddress,String pickupCity,String toName,String toMobile,String destinationAddress,String mass) {
			try {
				con = DBConnection.getConnection();
				stmt  = con.createStatement();
				
			///SQL	
				String sql =  "update packagedetails set pickupAddress='"+pickupAddress+"',pickupCity='"+pickupCity+"',toName='"+toName+"',toMobile='"+toMobile+"',destinationAddress='"+destinationAddress+"',mass='"+mass+"'"
						+ "where id = '"+id+"'";
				
				int rs = stmt.executeUpdate(sql);
				
	            if(rs>0) 
	            {
					isSuccess = true;
				}
				else
				{
					isSuccess = false;
				}
			}catch(Exception e ) {
				e.printStackTrace();
			}
			return isSuccess;
		}
		
		//DELETE
		public static boolean deletedata(String id) {
			
			int convID = Integer.parseInt(id);
			
			try {
				con = DBConnection.getConnection();
				stmt = con.createStatement();
				
				String sql = "delete from packagedetails where id='"+convID+"'";
				
				int rs = stmt.executeUpdate(sql);
				
	            if(rs>0) 
	            {
					
					isSuccess = true;
				}
				else
				{
					isSuccess = false;
				}
	            
			}catch(Exception e) {
			
				e.printStackTrace();
			}
			return isSuccess;
		}
		
		///chat GPT
		public static PackageDetails getLastInsertedPackage() {
		    PackageDetails lastPackage = null;
		    
		    try {
		        // Establish database connection
		        con = DBConnection.getConnection();
		        stmt = con.createStatement();
		        
		        // SQL query to get the last inserted record based on the highest ID
		        String sql = "SELECT * FROM packagedetails ORDER BY id DESC LIMIT 1";
		        rs = stmt.executeQuery(sql);
		        
		        if (rs.next()) {
		            // Extract the data from the result set
		            int id = rs.getInt("id");
		            String pickupAddress = rs.getString("pickupAddress");
		            String pickupCity = rs.getString("pickupCity");
		            String toName = rs.getString("toName");
		            String toMobile = rs.getString("toMobile");
		            String destinationAddress = rs.getString("destinationAddress");
		            String mass = rs.getString("mass");
		            
		            // Create a PackageDetails object with the retrieved data
		            lastPackage = new PackageDetails(id, pickupAddress, pickupCity, toName, toMobile, destinationAddress, mass);
		        }
		        
		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        // Close database connection if necessary
		        try {
		            if (rs != null) rs.close();
		            if (stmt != null) stmt.close();
		            if (con != null) con.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }
		    
		    return lastPackage;
		}

}


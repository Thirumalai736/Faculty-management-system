package com.faculty.repository;
import java.sql.*;
import java.util.*;
import com.faculty.model.Faculty;
import com.faculty.util.DBConnection;
public class FacultyRepository {
    // 1. Save (Create)
    public int save(Faculty f) {
        int status = 0;
        String query = "INSERT INTO faculty(name,department,email,designation) VALUES(?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {   
            ps.setString(1, f.getName());
            ps.setString(2, f.getDepartment());
            ps.setString(3, f.getEmail());
            ps.setString(4, f.getDesignation());
            status = ps.executeUpdate();
           
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    // 2. Find All (Read)
    public List<Faculty> findAll() {
        List<Faculty> list = new ArrayList<>();
        String query = "SELECT * FROM faculty";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Faculty f = new Faculty();
                f.setId(rs.getInt("id"));
                f.setName(rs.getString("name"));
                f.setDepartment(rs.getString("department"));
                f.setEmail(rs.getString("email"));
                f.setDesignation(rs.getString("designation"));
                list.add(f);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    // 3. Find By ID (Used for Edit page) - FIXES YOUR JSP ERROR
    public Faculty findById(int id) {
        Faculty f = null;
        String query = "SELECT * FROM faculty WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    f = new Faculty();
                    f.setId(rs.getInt("id"));
                    f.setName(rs.getString("name"));
                    f.setDepartment(rs.getString("department"));
                    f.setEmail(rs.getString("email"));
                    f.setDesignation(rs.getString("designation"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    // 4. Update
    public int update(Faculty f) {
        int status = 0;
        String query = "UPDATE faculty SET name=?, department=?, email=?, designation=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, f.getName());
            ps.setString(2, f.getDepartment());
            ps.setString(3, f.getEmail());
            ps.setString(4, f.getDesignation());
            ps.setInt(5, f.getId());
            status = ps.executeUpdate();          
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    // 5. Delete
    public int delete(int id) {
        int status = 0;
        String query = "DELETE FROM faculty WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, id);
            status = ps.executeUpdate();    
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}
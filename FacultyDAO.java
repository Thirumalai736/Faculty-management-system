package com.faculty.dao;
import java.sql.*;
import java.util.*;
import com.faculty.model.Faculty;
import com.faculty.util.DBConnection;
public class FacultyDAO {
    public static int addFaculty(Faculty f) {
        int status = 0;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO faculty(name,department,email,designation) VALUES(?,?,?,?)");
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
    public static List<Faculty> getAllFaculty() {
        List<Faculty> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM faculty");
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
    public static int deleteFaculty(int id) {
        int status = 0;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM faculty WHERE id=?");
            ps.setInt(1, id);
            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}
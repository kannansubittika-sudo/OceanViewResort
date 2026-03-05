package com.myapp.dao;

import com.myapp.model.rooms;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    private final Connection conn = DBConnection.getConnection();

    public List<rooms> getAllRooms() {
        List<rooms> rooms = new ArrayList<>();
        String sql = "SELECT * FROM room";

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
              rooms r = new rooms();
                r.setRoomId(rs.getInt("room_id"));
                r.setRoomType(rs.getString("room_type"));
                r.setStatus(rs.getString("status"));
                rooms.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rooms;
    }
}
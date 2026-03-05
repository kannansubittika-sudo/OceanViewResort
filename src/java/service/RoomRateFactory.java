/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

/**
 *
 * @author ADMIN
 */


public class RoomRateFactory {
    public static RoomRateStrategy getStrategy(String roomType) {
        if (roomType == null) return new StandardRoomRateStrategy();
        if ("Deluxe".equalsIgnoreCase(roomType)) {
            return new DeluxeRoomRateStrategy();
        }
        return new StandardRoomRateStrategy();
    }
}

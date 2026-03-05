/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

/**
 *
 * @author ADMIN
 */

public class DeluxeRoomRateStrategy implements RoomRateStrategy {
    @Override
    public double getRatePerNight() {
        return 12000.0;
    }
}
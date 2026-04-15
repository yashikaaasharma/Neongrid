package com.arjun.neongrid.server;

/**
 * Entry point for the headless standalone server.
 * Author: Arjun Jain
 */
public class ServerLauncher {
    public static void main(String[] args) {
        System.out.println("Starting NeonGrid Server...");
        NeonServer server = new NeonServer();
        server.start();
    }
}

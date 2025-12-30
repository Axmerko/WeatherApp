//
//  WatchViewModel.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation
import WatchConnectivity
import SwiftUI

// Pomocná struktura pro město na hodinkách
struct WatchCity: Identifiable {
    let id = UUID()
    let name: String
    let lat: Double
    let lon: Double
}

class WatchViewModel: NSObject, ObservableObject, WCSessionDelegate {
    
    // Místo jednoho stringu teď držíme SEZNAM měst
    @Published var cities: [WatchCity] = []
    
    override init() {
        super.init()
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }
    
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        DispatchQueue.main.async {
            // Čekáme klíč "citiesList", který bude obsahovat pole slovníků
            if let rawCities = message["citiesList"] as? [[String: Any]] {
                self.cities = rawCities.compactMap { dict in
                    guard let name = dict["name"] as? String,
                          let lat = dict["lat"] as? Double,
                          let lon = dict["lon"] as? Double else { return nil }
                    
                    return WatchCity(name: name, lat: lat, lon: lon)
                }
            }
        }
    }
    
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {}
}

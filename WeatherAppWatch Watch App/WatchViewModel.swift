//
//  WatchViewModel.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation
import WatchConnectivity
import SwiftUI

class WatchViewModel: NSObject, ObservableObject, WCSessionDelegate {
    
    // Data, která zobrazíme na displeji hodinek
    @Published var cityName: String = "Čekám..."
    @Published var temperature: String = "--"
    
    override init() {
        super.init()
        // Aktivace relace na straně hodinek
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }
    
    // 1. Přijetí zprávy z telefonu
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        DispatchQueue.main.async {
            if let city = message["city"] as? String {
                self.cityName = city
            }
            if let temp = message["temp"] as? String {
                self.temperature = temp
            }
        }
    }
    
    // 2. Povinná metoda pro aktivaci (WCSessionDelegate)
    // Bez této metody to hlásí tu chybu "does not conform"
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        // Zde nemusíme nic dělat, jen musí existovat
    }
}

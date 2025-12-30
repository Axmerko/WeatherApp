//
//  WatchConnector.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation
import WatchConnectivity

class WatchConnector: NSObject, WCSessionDelegate {
    
    static let shared = WatchConnector()
    
    private override init() {
        super.init()
        // Aktivace relace, pokud je podporována
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }
    
    // Funkce pro odeslání dat do hodinek
    func sendToWatch(city: String, temp: String) {
        // Kontrola, zda jsou hodinky spárované a dostupné
        if WCSession.default.isReachable {
            let message = ["city": city, "temp": temp]
            WCSession.default.sendMessage(message, replyHandler: nil) { error in
                print("Chyba odesílání na hodinky: \(error.localizedDescription)")
            }
        }
    }
    
    // --- Povinné metody delegáta pro iOS (musí tu být, i když jsou prázdné) ---
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {}
    func sessionDidBecomeInactive(_ session: WCSession) {}
    func sessionDidDeactivate(_ session: WCSession) {
        // Podpora pro přepínání více hodinek
        WCSession.default.activate()
    }
}

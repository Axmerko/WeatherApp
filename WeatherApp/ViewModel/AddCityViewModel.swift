//
//  AddCityViewModel.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation
import CoreData
import SwiftUI

class AddCityViewModel: ObservableObject {
    
    // Vstupy z UI
    @Published var cityName: String = ""
    @Published var checkResult: String = "" // Text pro label pod Checkem
    
    // Uložené souřadnice po kliknutí na Check
    private var foundLat: Double = 0.0
    private var foundLon: Double = 0.0
    
    let viewContext: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.viewContext = context
    }
    
    // --- ZADÁNÍ: Volání funkce v SDK mám obaleno do vlastní metody ---
    
    // 1. Toto simuluje "SDK" (černá skříňka, kterou voláme)
    private func mockSDKSearch(query: String) -> (lat: Double, lon: Double)? {
        // Simulace: Pokud zadáš Brno, vrátí souřadnice Brna. Jinak náhodu nebo 0.
        // To nám pomůže pak v Unit Testech.
        let database: [String: (Double, Double)] = [
            "brno": (49.1951, 16.6068),
            "toronto": (43.6510, -79.3470),
            "praha": (50.0755, 14.4378)
        ]
        return database[query.lowercased()]
    }
    
    // 2. Toto je ta "Vlastní metoda" obalující SDK
    func checkCityLocation() {
        if let coordinates = mockSDKSearch(query: cityName) {
            self.foundLat = coordinates.lat
            self.foundLon = coordinates.lon
            // ZADÁNÍ: v textovém labelu ukáže pro kontrolu nalezenou pozici
            self.checkResult = "Nalezeno: Lat: \(coordinates.lat), Lon: \(coordinates.lon)"
        } else {
            self.checkResult = "Město nenalezeno v SDK databázi."
            self.foundLat = 0.0
            self.foundLon = 0.0
        }
    }
    
    // --- ZADÁNÍ: Design obrazovky a přidání do Core Data ---
    func saveCity(dismissAction: () -> Void) {
        // Validace
        guard !cityName.isEmpty else { return }
        
        let newCity = CityEntity(context: viewContext)
        newCity.name = cityName
        // Pokud uživatel nedal Check, uložíme 0.0, jinak nalezené
        newCity.lat = foundLat
        newCity.lon = foundLon
        
        do {
            try viewContext.save()
            dismissAction() // Zavře okno po uložení
        } catch {
            print("Chyba ukládání: \(error)")
        }
    }
}

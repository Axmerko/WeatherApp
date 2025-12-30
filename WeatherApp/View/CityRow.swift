//
//  CityRow.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI

struct CityRow: View {
    let cityName: String
    // Nové parametry pro API
    let lat: Double
    let lon: Double
    
    // Stav pro teplotu (na začátku nevíme -> "Loading...")
    @State private var temperatureString: String = "..."
    @State private var condition: String = "Cloudy" // Placeholder
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(cityName)
                    .font(.headline)
                    .fontWeight(.bold)
                
                Text(condition)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(temperatureString)
                .font(.system(size: 32))
                .fontWeight(.light)
        }
        .padding(.vertical, 8)
        // Jakmile se řádek objeví, spustí se tento kód
        .task {
            await loadWeather()
        }
    }
    
    // Funkce pro zavolání naší služby
        private func loadWeather() {
            // Pokud nemáme souřadnice (např. 0,0), nestahujeme
            guard lat != 0, lon != 0 else { return }
            
            Task {
                do {
                    // Zavoláme WeatherService
                    let temp = try await WeatherService.shared.downloadTemperature(lat: lat, lon: lon)
                    
                    // Aktualizujeme UI
                    self.temperatureString = "\(Int(temp))°"
                    
                    // ---------------------------------------------------------
                    // SEM VLOŽ TENTO ŘÁDEK:
                    WatchConnector.shared.sendToWatch(city: cityName, temp: "\(Int(temp))°")
                    // ---------------------------------------------------------
                    
                } catch {
                    print("Chyba při stahování počasí: \(error)")
                    self.temperatureString = "?"
                }
            }
        }
}

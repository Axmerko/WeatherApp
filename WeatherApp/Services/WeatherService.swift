//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation

// 1. Struktury pro mapování JSONu z API
// API vrací: { "current_weather": { "temperature": 15.5, ... } }
struct WeatherResponse: Codable {
    let current_weather: CurrentWeather
}

struct CurrentWeather: Codable {
    let temperature: Double
}

// 2. Třída, která zařídí stažení
class WeatherService {
    
    // Singleton - abychom nemuseli vytvářet instanci pořád dokola
    static let shared = WeatherService()
    
    // Funkce pro stažení teploty
    func downloadTemperature(lat: Double, lon: Double) async throws -> Double {
        // Sestavení URL pro Open-Meteo
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(lat)&longitude=\(lon)&current_weather=true"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // Stažení dat (nový způsob v iOS - async/await)
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // Převod JSONu na naše struktury
        let decodedResponse = try JSONDecoder().decode(WeatherResponse.self, from: data)
        
        return decodedResponse.current_weather.temperature
    }
}

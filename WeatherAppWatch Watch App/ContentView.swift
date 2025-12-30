//
//  ContentView.swift
//  WeatherAppWatch Watch App
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WatchViewModel()
    
    var body: some View {
        VStack {
            Text("My Weather")
                .font(.headline)
                .foregroundColor(.accentColor)
            
            // Seznam měst
            List(viewModel.cities) { city in
                WatchCityRow(city: city)
            }
        }
    }
}

// Malý view pro řádek na hodinkách (stahuje si počasí sám)
struct WatchCityRow: View {
    let city: WatchCity
    @State private var temperature: String = "..."
    
    var body: some View {
        HStack {
            Text(city.name)
                .font(.body)
            Spacer()
            Text(temperature)
                .fontWeight(.bold)
        }
        .task {
            // Stáhne teplotu pomocí sdílené WeatherService
            do {
                let temp = try await WeatherService.shared.downloadTemperature(lat: city.lat, lon: city.lon)
                temperature = "\(Int(temp))°"
            } catch {
                temperature = "?"
            }
        }
    }
}

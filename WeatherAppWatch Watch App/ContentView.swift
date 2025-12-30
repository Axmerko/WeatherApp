//
//  ContentView.swift
//  WeatherAppWatch Watch App
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI

struct ContentView: View {
    // Vytvoříme instanci ViewModelu, který poslouchá telefon
    @StateObject private var viewModel = WatchViewModel()
    
    var body: some View {
        VStack {
            // Zadání: Nadpis MyWeather a teplota
            Text("My Weather")
                .font(.headline)
                .foregroundColor(.accentColor)
            
            Spacer()
            
            Text(viewModel.cityName)
                .font(.caption)
            
            Text(viewModel.temperature)
                .font(.system(size: 40))
                .fontWeight(.bold)
            
            Spacer()
        }
        .padding()
    }
}

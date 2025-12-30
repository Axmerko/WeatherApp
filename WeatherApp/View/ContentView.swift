//
//  ContentView.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 29.12.2025.
//

import SwiftUI
import CoreData

struct ContentView: View {
    // 1. Přístup k databázi
    @Environment(\.managedObjectContext) private var viewContext
    
    // 2. ViewModel pro logiku seznamu (mazání)
    @StateObject private var viewModel: MainViewModel
    
    // 3. Načtení dat (seřazeno podle jména)
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CityEntity.name, ascending: true)],
        animation: .default)
    private var cities: FetchedResults<CityEntity>
    
    // Stav pro zobrazení okna "Add City"
    @State private var showingAddCity = false

    // Vlastní inicializátor pro předání kontextu do ViewModelu
    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: MainViewModel(context: context))
    }

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("My Weather")
                    .font(.title3)
                    .bold()
                    .foregroundColor(.black)
                    .textCase(nil)) {
                    
                    // Cyklus přes města
                    ForEach(cities) { city in
                        // Řádek tabulky (stahuje si počasí sám)
                        CityRow(
                            cityName: city.name ?? "Unknown",
                            lat: city.lat,
                            lon: city.lon
                        )
                    }
                    // Mazání gestem
                    .onDelete { indexSet in
                        viewModel.deleteCity(at: indexSet, cities: cities)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddCity = true
                    }) {
                        Text("+ Add City")
                    }
                }
            }
            // Zobrazení formuláře pro přidání
            .sheet(isPresented: $showingAddCity) {
                AddCityView(context: viewContext)
            }
            // --- ZDE JE TA NOVÁ ČÁST PRO HODINKY ---
            // 1. Když se změní počet měst (přidání/smazání), pošleme nový seznam
            .onChange(of: cities.count) { _ in
                WatchConnector.shared.updateWatchList(cities: Array(cities))
            }
            // 2. Při startu aplikace taky pošleme aktuální seznam
            .onAppear {
                WatchConnector.shared.updateWatchList(cities: Array(cities))
            }
        }
    }
}

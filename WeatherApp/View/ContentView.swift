//
//  ContentView.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 29.12.2025.
//

import SwiftUI
import CoreData

struct ContentView: View {
    // 1. Přístup k databázi přes Environment (posílá to tam systém/App soubor)
    @Environment(\.managedObjectContext) private var viewContext
    
    // 2. ViewModel - držíme ho jako @StateObject, protože View ho vlastní (vytváří)
    // Inicializujeme ho až v initu nebo pomocí .onAppear, ale tady to uděláme "lazy" trikem
    @StateObject private var viewModel: MainViewModel
    
    // 3. Načtení dat z Core Data
    // FetchRequest se automaticky aktualizuje, když se změní data v DB.
    // Řadíme podle jména (name) vzestupně (ascending: true).
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CityEntity.name, ascending: true)],
        animation: .default)
    private var cities: FetchedResults<CityEntity>
    
    // Stav pro zobrazení okna "Add City"
    @State private var showingAddCity = false

    // Vlastní inicializátor, abychom mohli správně vytvořit ViewModel s Contextem
    init(context: NSManagedObjectContext) {
        // Vytvoříme instanci ViewModelu a předáme mu context
        _viewModel = StateObject(wrappedValue: MainViewModel(context: context))
    }

    var body: some View {
        NavigationStack {
            List {
                // Sekce s nadpisem "My Weather" podle zadání
                Section(header: Text("My Weather")
                    .font(.title3)
                    .bold()
                    .foregroundColor(.black)
                    .textCase(nil)) { // textCase(nil) zabrání automatickému převodu na VELKÁ PÍSMENA
                    
                    // Cyklus přes všechna načtená města
                    ForEach(cities) { city in
                        CityRow(
                            cityName: city.name ?? "Unknown", // CoreData stringy jsou Optional, musíme ošetřit
                            condition: "Cloudy", // Zatím natvrdo (API doděláme)
                            temperature: "20°"   // Zatím natvrdo
                        )
                    }
                    // Swipe to delete akce delegovaná na ViewModel
                    .onDelete { indexSet in
                        viewModel.deleteCity(at: indexSet, cities: cities)
                    }
                }
            }
            .listStyle(.insetGrouped) // Moderní vzhled seznamu (odpovídá screenshotu)
            .navigationTitle("") // Prázdný title, nahrazen sekcí
            .toolbar {
                // Tlačítko + Add City vpravo nahoře
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddCity = true
                    }) {
                        Text("+ Add City")
                    }
                }
            }
            // Zobrazení modálního okna (Sheet)
            .sheet(isPresented: $showingAddCity) {
                // Zde později vložíme AddCityView
                Text("Tady bude formulář pro přidání města")
                    .presentationDetents([.medium, .large]) // Aby to vypadalo jako karta
            }
        }
    }
}

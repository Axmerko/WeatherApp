//
//  WeatherAppApp.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 29.12.2025.
//

import SwiftUI

@main
struct WeatherExamApp: App {
    // PersistenceController je vygenerovaný kód pro Core Data stack
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            // ZMĚNA ZDE: Posíláme context přímo do initu
            ContentView(context: persistenceController.container.viewContext)
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

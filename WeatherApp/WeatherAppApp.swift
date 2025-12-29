//
//  WeatherAppApp.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 29.12.2025.
//

import SwiftUI

@main
struct WeatherAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

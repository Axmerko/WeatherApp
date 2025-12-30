//
//  MainViewModel.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import Foundation
import CoreData
import SwiftUI

// ViewModel musí dědit od ObservableObject, aby View mohlo reagovat na změny.
class MainViewModel: ObservableObject {
    
    // Odkaz na databázi (Context), abychom mohli mazat/ukládat.
    let viewContext: NSManagedObjectContext
    
    // Inicializátor - ViewModel musíme při vytvoření dát "klíč" k databázi.
    init(context: NSManagedObjectContext) {
        self.viewContext = context
    }
    
    // Funkce pro smazání města (např. přejetím prstu - swipe to delete)
    // Přijímá:
    // 1. offsets: Který řádek uživatel maže.
    // 2. cities: Aktuální seznam načtených měst (z FetchRequestu).
    func deleteCity(at offsets: IndexSet, cities: FetchedResults<CityEntity>) {
        // Projdeme všechny indexy, které chce uživatel smazat
        offsets.forEach { index in
            let cityToDelete = cities[index]
            viewContext.delete(cityToDelete) // Označíme ke smazání
        }
        
        // Pokusíme se změny trvale uložit do databáze
        saveContext()
    }
    
    // Pomocná funkce pro uložení změn
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            // V reálné appce bychom chybu logovali lépe, u zkoušky stačí print
            let nsError = error as NSError
            print("Chyba při ukládání Core Data: \(nsError), \(nsError.userInfo)")
        }
    }
}

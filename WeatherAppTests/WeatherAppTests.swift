//
//  WeatherAppTests.swift
//  WeatherAppTests
//
//  Created by Miroslav Adrian Axmann on 29.12.2025.
//

import XCTest
import CoreData
@testable import WeatherApp // Důležité: Zpřístupní kód naší aplikace pro testy

final class WeatherExamTests: XCTestCase {

    var viewModel: AddCityViewModel!
    var context: NSManagedObjectContext!

    // Tato funkce se spustí PŘED každým testem (příprava)
    override func setUpWithError() throws {
        // Použijeme in-memory databázi pro testy (neukládá na disk)
        let container = NSPersistentContainer(name: "WeatherExam")
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]
        
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Chyba in-memory DB: \(error)")
            }
        }
        context = container.viewContext
        viewModel = AddCityViewModel(context: context)
    }

    // Tato funkce se spustí PO každém testu (úklid)
    override func tearDownWithError() throws {
        viewModel = nil
        context = nil
    }

    // --- ZADÁNÍ: Test kontrolující lokaci v určité toleranci ---
    func testLocationTolerance() {
        // 1. Arrange (Nastavení vstupu)
        viewModel.cityName = "Brno"
        
        // 2. Act (Provedení akce - simulace kliknutí na Check)
        viewModel.checkCityLocation()
        
        // 3. Assert (Ověření výsledku)
        // Očekávané souřadnice Brna v naší "mock" DB jsou: 49.1951, 16.6068
        
        // Testujeme Latitude s tolerancí 1 stupeň
        XCTAssertEqual(
            viewModel.foundLat,
            49.1951,
            accuracy: 1.0,
            "Latitude je mimo toleranci 1 stupně!"
        )
        
        // Testujeme Longitude s tolerancí 1 stupeň
        XCTAssertEqual(
            viewModel.foundLon,
            16.6068,
            accuracy: 1.0,
            "Longitude je mimo toleranci 1 stupně!"
        )
    }
}

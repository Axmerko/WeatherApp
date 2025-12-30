//
//  CityRow.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI

// Tento struct reprezentuje jeden řádek v seznamu měst.
// Je to "hloupá" komponenta - jen zobrazuje data, která dostane.
struct CityRow: View {
    // Vlastnosti, které řádek potřebuje znát
    let cityName: String
    let condition: String // Např. "Cloudy"
    let temperature: String // Např. "38"
    
    var body: some View {
        HStack { // Horizontální kontejner (položky vedle sebe)
            
            // Vlevo: Název města a stav počasí pod sebou
            VStack(alignment: .leading, spacing: 4) {
                Text(cityName)
                    .font(.headline) // Tučnější písmo pro město
                    .fontWeight(.bold)
                
                Text(condition)
                    .font(.subheadline)
                    .foregroundColor(.gray) // Šedá barva pro popis
            }
            
            Spacer() // "Pružina", která odtlačí teplotu doprava
            
            // Vpravo: Teplota
            Text(temperature)
                .font(.system(size: 32)) // Velké písmo
                .fontWeight(.light)      // Tenký řez písma (podle designu)
        }
        .padding(.vertical, 8) // Trochu vzduchu nahoře a dole
    }
}

// Náhled pro Xcode Canvas (abys viděl, jak to vypadá bez spouštění)
struct CityRow_Previews: PreviewProvider {
    static var previews: some View {
        List {
            CityRow(cityName: "Toronto", condition: "Cloudy", temperature: "38")
            CityRow(cityName: "Brno", condition: "Rainy", temperature: "15")
        }
    }
}

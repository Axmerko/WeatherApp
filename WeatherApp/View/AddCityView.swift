//
//  AddCityView.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI
import CoreData

struct AddCityView: View {
    // Potřebujeme zavřít okno (dismiss)
    @Environment(\.dismiss) private var dismiss
    
    // ViewModel vlastnící logiku
    @StateObject private var viewModel: AddCityViewModel
    
    // Inicializátor pro předání kontextu
    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: AddCityViewModel(context: context))
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Horní lišta (Cancel) - simulace podle screenshotu
            HStack {
                Button("Cancel") {
                    dismiss()
                }
                .foregroundColor(.black)
                Spacer()
            }
            .padding()
            
            // Nadpis
            Text("My Weather")
                .font(.title3)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            Divider()
            
            // Šedý box s formulářem
            VStack(alignment: .leading, spacing: 10) {
                Text("City name")
                    .font(.caption)
                    .foregroundColor(.gray)
                
                TextField("Brno", text: $viewModel.cityName)
                    .padding(10)
                    .background(Color.white)
                    .border(Color.black, width: 1)
                
                // Tlačítko Check (Secondary style)
                HStack {
                    Spacer()
                    Button("Check") {
                        viewModel.checkCityLocation()
                    }
                    .buttonStyle(WeatherButtonStyle(variant: .secondary))
                    Spacer()
                }
                .padding(.top, 10)
                
                // Label pro výsledek kontroly
                if !viewModel.checkResult.isEmpty {
                    Text(viewModel.checkResult)
                        .font(.footnote)
                        .foregroundColor(.green)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding()
            .background(Color.white) // Šedé pozadí boxu
            .padding(.horizontal)
            
            Spacer()
            
            // Tlačítko Save (Primary style)
            Button("Save") {
                viewModel.saveCity {
                    dismiss()
                }
            }
            .buttonStyle(WeatherButtonStyle(variant: .primary))
            .padding(.bottom, 30) // Tlačítko je dole
        }
        .background(Color.white)
    }
}

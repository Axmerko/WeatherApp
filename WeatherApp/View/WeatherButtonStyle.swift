//
//  WeatherButtonStyle.swift
//  WeatherApp
//
//  Created by Miroslav Adrian Axmann on 30.12.2025.
//

import SwiftUI

// Enum pro určení varianty tlačítka (Plné vs Obrys)
enum ButtonVariant {
    case primary   // Modré (Save)
    case secondary // Bílé (Check)
}

struct WeatherButtonStyle: ButtonStyle {
    let variant: ButtonVariant
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 10)
            .padding(.horizontal, 30)
            .frame(minWidth: 120) // Aby byla dost široká
            .background(variant == .primary ? Color.blue.opacity(0.6) : Color.white)
            .foregroundColor(variant == .primary ? .white : .black)
            .cornerRadius(20) // Kulaté rohy
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray, lineWidth: variant == .secondary ? 1 : 0)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0) // Efekt stisknutí
    }
}

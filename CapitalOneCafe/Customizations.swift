//
//  Sizes.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/16/25.
//

import Foundation

enum CupSize: String, CaseIterable { // pascal casing for types
    case Small
    case Medium
    case Large
    
    var basePrice: Double {
        switch self {
        case .Small:
            return 4
        case .Medium:
            return 4.25
        case .Large:
            return 4.75
        } // switch ending brace
    } // var body ending brace
} // enum ending brace

enum DrinkTemp: String, CaseIterable {
    case Hot
    case Iced
}

enum MilkType: String, CaseIterable {
    case Almond
    case Oat
    case Soy
}

enum Locations: String, CaseIterable, Identifiable {
    case Detroit
    case Chicago
    case Miami
    case Austin
    
    var id: Self { self }
    var options: String {
        switch self {
        case .Detroit:
            return "Detroit - Downtown                                                                                                                                                                "
        case .Chicago:
            return "Chicago - Hyde Park"
        case .Miami:
            return "Miami - Brickell Cafe"
        case .Austin:
            return "Austin - Downtown                                                                                                                                                                "
        } // switch ending brace
    } // var body ending brace
} // enum ending brace

//
//  MenuItems.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/13/25.
//

import Foundation

struct Drink: Hashable { // Drink (capital D) describes the coffee/tea's name and asset name
    var name: String
    var assetName: String
    var size: CupSize = .Small
    var temp: DrinkTemp = .Hot
    var milk: MilkType = .Almond
    var sugars: Int = 0
    var specialRequest: String?

    func drinkPrice() -> Double {
        var price = size.basePrice
        
        if milk == .Almond {
            price = price + 0.5
        } // almond ending brace
        
        if milk == .Oat {
            price = price + 0.6
        } // oat ending brace
        
        if milk == .Soy {
            price = price + 0.7
        } // soy ending brace
        
        return price
    }
    
    func calculatedPrice() -> Double {
        let finalPrice = drinkPrice()
        let taxRate = 0.06
        return finalPrice + (finalPrice * taxRate)
    } // func ending brace
} // struct ending brace

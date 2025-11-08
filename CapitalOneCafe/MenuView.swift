//
//  CoffeeView.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/13/25.
//

import SwiftUI

struct MenuView: View {
    var menuItem: Drink
    var body: some View {
        VStack {
            Image(menuItem.assetName)
                .resizable()
                .scaledToFit()
                .cornerRadius(15)
                .padding()
                .shadow(radius: 4)
            Text(menuItem.name)
                .font(.system(size: 25))
                .padding()
                .foregroundColor(.fortext)
        } // vstack ending brace
        .background (
            RoundedRectangle(cornerRadius: 25)
                .stroke(.capitalBlue, lineWidth: 3)
                .shadow(radius: 1)
        ) // background ending parenthesis
        .scaledToFit()
        .padding()
    } // var body ending brace
} // struct ending brace


// this is for each of the coffee tiles
// LEAVE IT ALONE!!!!
#Preview {
    let matcha = Drink(name: "Matcha Latte", assetName: "matcha")
    let caramel = Drink(name: "Caramel Latte", assetName: "caramel")
    let cappuccino = Drink(name: "Cappuccino", assetName: "cap")
    let pumpkin = Drink(name: "Pumpkin Pie Latte", assetName: "pumpkin")
    let maple = Drink(name: "Maple Flash Brew", assetName: "maple")
    let cinnamon = Drink(name: "Cinnamon Latte", assetName: "cinnamon")
    MenuView(menuItem: cinnamon)
}

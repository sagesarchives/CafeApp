//
//  ContentView.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/13/25.
//

import SwiftUI

struct ContentView: View {
    @State var selectedLocation: Locations = .Austin
    
    // Staple Drinks Menu
    var drinkMenu: [Drink] = [
        Drink(name: "Matcha Latte", assetName: "matcha"),
        Drink(name: "Caramel Latte", assetName: "caramel"),
        Drink(name: "Cappuccino", assetName: "cap") ]
    
    // Holiday Drinks Menu
    var holidayMenu: [Drink] = [
        Drink(name: "Pumpkin Latte", assetName: "pumpkin"),
        Drink(name: "Maple Brew", assetName: "maple"),
        Drink(name: "Cinnamon Latte", assetName: "cinnamon") ]
    
    // Code Starts
    var body: some View {
        
        NavigationStack {
            VStack (spacing: -8) {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .frame(width: 350, height: 120)
                Picker ("Choose Your Cafe:", selection: $selectedLocation) {
                    ForEach(Locations.allCases) { category in
                        Text(category.options).tag(category)
                    } // foreach ending brace
                    .bold()
                } .pickerStyle(.navigationLink) // picker ending brace
                    .bold()
                    //.scaleEffect(1.1)
                    .scaledToFit()
                    .padding(.horizontal)
                    .padding(.horizontal)
                    .foregroundColor(.textBlue)
                    .font(.system(size: 18))
                    .padding(.top)
                    .padding(.bottom)
            } // vstack ending brace
            Text("Handcrafted Beverages")
                .bold()
                .font(.system(size: 25))
                .frame(width: 360, alignment: .leading)
            Text("Enjoy Our Specially Curated Signature Drinks")
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(drinkMenu, id: \.self) { Drink in
                            NavigationLink {
                                CustomizationView(drink: Drink, customerName: "")
                            } label: {
                                MenuView(menuItem:
                                Drink)
                                .accentColor(Color.black)
                            } // label ending brace
                        } //for each ending brace
                    } // hstack ending brace
                } // staple drinks scrollview ending brace
                //.padding()
                
                Text("Seasonal Sips")
                    .bold()
                    .font(.system(size: 25))
                    .frame(width: 360, alignment: .leading)
                Text("  Fall In Love With Our Crafted Specialty Drinks")
                    .frame(width: 360, alignment: .leading)
                
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(holidayMenu, id: \.self) { Drink in
                            NavigationLink {
                                CustomizationView(drink: Drink, customerName: "")
                            } label: {
                                MenuView(menuItem:
                                Drink)
                                .accentColor(Color.black)
                            } // label ending brace
                        } // for each ending brace
                    } // hstack ending brace
                } // holiday drinks scrollview ending brace
                
                // LEAVE ALONE UNTIL ALL VIEWS ARE DONE
        } // nav stack ending brace
    } // var body ending brace
} // struct ending view


// leave this page for navigation and scroll views
// LEAVE IT ALONE!!!!!
#Preview {
    ContentView()
}

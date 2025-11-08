//
//  CustomizationView.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/13/25.
//

import SwiftUI

struct CustomizationView: View {
    @State var drink: Drink // var drink caling the type Drink's name and asset name
    @State var customerName: String
    @State var showingSheet: Bool = false
    @State private var specialRequest: String = ""
    
    var body: some View {
            Image(drink.assetName)
                .resizable()
                .scaledToFit()
                .clipShape(Circle())
                .padding(.top)
                .shadow(radius: 3)
            Text("Size:")
                .font(.system(size: 25))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            Picker("Select a size",
                   selection:$drink.size) {
                ForEach(CupSize.allCases, id: \.self) {
                    Text($0.rawValue)
                } // foreach ending brace
            } .pickerStyle(.segmented) // picker ending brace
                .padding(.horizontal)
            Text("Milk:")
                .font(.system(size: 25))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            Picker("Select your milk choice",
                   selection:$drink.milk) {
                ForEach(MilkType.allCases, id: \.self) {
                    Text($0.rawValue)
                } // foreach ending brace
            } .pickerStyle(.segmented) // picker ending brace
                .padding(.horizontal)
            Text("Temperature:")
                .font(.system(size: 25))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            Picker("Select a temperature", selection:$drink.temp) {
                ForEach(DrinkTemp.allCases, id: \.self) {
                    Text($0.rawValue)
                } // foreach ending brace
            } .pickerStyle(.segmented) // picker ending brace
                .padding(.horizontal)
            HStack {
                Stepper("How many sugars?", value: $drink.sugars, in: 0...3)
                    .padding()
                Text("\(drink.sugars)")
                    .padding()
            } // hstack ending brace
            
            TextField("Enter your name", text: $customerName)
                .padding()
            
            TextField("Special Requests", text: $specialRequest)
                .padding()
            
            Button ("Place order") {
                updateOrder()
                showingSheet.toggle()
            } .buttonStyle(.borderedProminent) // button ending brace
                .tint(.textBlue)
                .sheet(isPresented: $showingSheet) {
                    OrderConfirmationView(menuItem: drink, customerName: customerName)
                } // sheet ending brace
        } // var body ending brace
    
        func updateOrder() {
            if specialRequest != "" {
                drink.specialRequest = specialRequest
            } // if statement ending brace
        } // func ending brace
    
} // struct ending brace

// leave for coffee add-ons/customizations
// LEAVE IT ALONE!!!!!
#Preview {
    CustomizationView(drink: Drink(name: "Matcha Latte", assetName: "matcha"), customerName: "")
}

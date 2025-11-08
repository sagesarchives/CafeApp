//
//  OrderConfirmationView.swift
//  CapitalOneCafe
//
//  Created by Nyla Wilson on 10/13/25.
//

import SwiftUI

struct OrderConfirmationView: View {
    let menuItem: Drink
    let customerName: String

    
    var body: some View {
        VStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.darkGreen)
                .font(.system(size: 50))
                .padding(.bottom)
                .shadow(radius:1)
            Text("Confirmed: Order #1234567")
                .font(.system(size: 25))
                .bold()
            Text("We're working hard on your order")
                .font(.system(size: 19))
        } // vstack ending brace
        .padding()
        VStack (spacing: 40) {
            ZStack {
                RoundedRectangle(cornerRadius: 13)
                    .frame(width: 340, height: 420)
                    .foregroundStyle(.capitalBlue)
                    .shadow(radius: 2)
                VStack (alignment: .center) {
                    Text("Order For: \(customerName)")
                        .foregroundColor(.white)
                        .bold()
                        .font(.system(size: 24))
                        .underline()
                        .padding(.bottom)
                    VStack (alignment: .leading) {
                        VStack (alignment: .leading, spacing: 7) {
                            HStack (alignment: .top, spacing: 50) {
                                Text("1x \(menuItem.size.rawValue) \(menuItem.temp.rawValue) \(menuItem.name)")
                                    .foregroundColor(.white)
                                Text("$\(menuItem.drinkPrice(), specifier: "%.2f")")
                                    .foregroundColor(.white)
                            } // drink + price hstack ending brace
                            Text("~ Customizations: \(menuItem.milk.rawValue) milk")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                                .padding(.leading)
                            HStack (alignment: .top, spacing: 129) {
                                Text(" MI 6% Sales Tax")
                                    .foregroundColor(.white)
                                Text("$0.06")
                                    .foregroundColor(.white)
                            } // sales tax hstack ending brace
                        } // vstack ending brace
                    } // vstack ending brace
                    .padding(.bottom)
                    if let specialRequest = menuItem.specialRequest {
                        Text("Your special request is \(specialRequest)")
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                    } //if statement ending brace
                    Text("______________________________")
                        .foregroundColor(.white)
                        .bold()
                    HStack {
                        Text("TOTAL")
                            .foregroundColor(.white)
                            .bold()
                            .font(.system(size: 30))
                            .padding(.horizontal)
                            .padding(.horizontal)
                        
                        Text("$\(menuItem.calculatedPrice(), specifier: "%.2f")")
                            .foregroundColor(.white)
                            .bold()
                            .font(.system(size: 30))
                            .padding(.horizontal)
                            .padding(.horizontal)
                    } // total hstack ending brace
                    .padding()
                    
                    Image(systemName: "cup.and.heat.waves.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 45))
                        .padding(.bottom)
                    Text("Estimated completion time: ")
                        .foregroundColor(.white)
                        .font(.system(size: 23))
                    Text("5 minutes")
                        .foregroundColor(.white)
                        .font(.system(size: 22))
                } // vstack ending brace
            } // zstack ending brace
            
            Image("fifty")
                .resizable()
                .scaledToFit()
                .padding(.horizontal)
                .shadow(radius: 5)
                .frame(width: 340)
        } // first vstack ending brace
    } // var body ending brace
} // struct ending brace

// leave for the confirmation page

// LEAVE IT ALONE!!!!
#Preview {
    OrderConfirmationView(menuItem: Drink(name: "Pumpkin Latte", assetName: "matcha"), customerName: "Briana")
}

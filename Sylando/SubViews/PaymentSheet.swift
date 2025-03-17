//
//  PaymentSheet.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct PaymentSheet: View {
    var user: User
    var body: some View {
        Form{
            Text("Vielen Dank für ihren Einkauf!")
                .font(.title)
            Spacer()
            Text("Name: \(user.name)")
                .font(.headline)
            Spacer()
                .frame(height: 20)
            Text("Email: \(user.email)")
                .font(.headline)
            Spacer()
                .frame(height: 20)
            Text("Straße: \(user.adress)")
                .font(.headline)
            Spacer()
                .frame(height: 20)
            Text("Stadt: \(user.city)")
                .font(.headline)
            Spacer()
            Text("Gesamtbetrag: 100€")
            
        }
        .formStyle(.columns)
        .presentationDragIndicator(.visible)
        .presentationDetents([.medium])
        .padding()
    }
}

#Preview {
    PaymentSheet(user: User(name: "Peter", email: "Peter@gmail.com", adress: "berliner strasse", city: "Berlin", cardHolder: "Peter", cardNumber: "143525452432"))
}

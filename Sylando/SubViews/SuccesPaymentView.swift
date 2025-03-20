//
//  PaymentSheet.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct SuccesPaymentView: View {
    var user: User
    @EnvironmentObject var shirtViewModel: ShirtsViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showNavigatorView = false
    @State private var showThanksAlert = false
    var body: some View {
        NavigationStack {
            Form{
                HStack{
                    Text("Vielen Dank für ihren Einkauf!")
                        .font(.title)
                }
                Section(header: Text("Persönliche Informationen").font(.headline)) {
                    
                    Text("Name: \(user.name)")
                        .font(.callout)
                    Text("Email: \(user.email)")
                        .font(.callout)
                    Text("Straße: \(user.adress)")
                        .font(.callout)
                    Text("Stadt: \(user.city)")
                        .font(.callout)
                }
                Section(header: Text("Produkte").font(.headline)) {
                    ForEach(cartViewModel.cartShirts) { shirt in
                        Text("T-Shirt: \(shirt.title)")
                            .font(.callout)
                            .underline()
                        Text("Preis: \(String(format: "%.2f", shirt.price)) €")
                            .font(.callout)
                    }
                }
                Text("Gesamtbetrag: \(cartViewModel.totalPrice(), specifier: "%.2f") €")
                    .font(.headline)
            }
            Button("Zurück zum Shop"){
                cartViewModel.cartShirtsRemoveAll()
                showThanksAlert.toggle()
            }
            .buttonStyle(.borderedProminent)
            .alert(isPresented: $showThanksAlert) {
                Alert(title: Text("Danke für ihre Bestellung!"), dismissButton: .default(Text("Ok")) {
                    showNavigatorView.toggle()
                })
            }
            .fullScreenCover(isPresented: $showNavigatorView){
                NavigatorView()
            }
            .formStyle(.columns)
            .presentationDragIndicator(.visible)
            .presentationDetents([.large])
            .padding()
        }
    }
}

#Preview {
    SuccesPaymentView(user: User(name: "Peter", email: "Peter@gmail.com", adress: "berliner strasse", city: "Berlin", cardHolder: "Peter", cardNumber: "143525452432"))
        .environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}

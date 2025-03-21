//
//  CartView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showUserInfo = false
    var body: some View {
        NavigationStack {
                List {
                        ForEach(cartViewModel.cartShirts) { cartShirt in
                            NavigationLink(destination: DesignFromShirt(shirt: cartShirt)){
                                CartListRowView(shirt: cartShirt)
                            }
                        }
                }
                .scrollContentBackground(.hidden)
                .listStyle(.grouped)
            VStack {
                Button(action: {
                    showUserInfo.toggle()
                }){
                    Text("Bezahlen")
                        .tint(.white)
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
            }
            Spacer()
                .frame(height: 100)
            .navigationTitle("Warenkorb")
            .navigationDestination(isPresented: $showUserInfo){
                UserInformation()
            }
        }
    }
}

#Preview {
    CartView()
        .environmentObject(CartViewModel())
        .environmentObject(ShirtsViewModel())
}

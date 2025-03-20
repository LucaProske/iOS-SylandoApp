//
//  CartView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    var body: some View {
        NavigationStack {
            List(cartViewModel.cartShirts) { cartShirt in
                CartListRowView(shirt: cartShirt)
            }
            NavigationLink(destination: UserInformation()){
                Text("Bezahlen")
                    .tint(.white)
                    .font(.headline)
                    .background{
                        RoundedRectangle(cornerRadius: 15.0)
                            .frame(width: 100, height: 40)
                    }
            }
            .padding()
        }
    }
}

#Preview {
    CartView()
        .environmentObject(CartViewModel())
        .environmentObject(ShirtsViewModel())
}

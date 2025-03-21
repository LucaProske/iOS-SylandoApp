//
//  CartListRowView.swift
//  Sylando
//
//  Created by Luca Proske on 19.03.25.
//

import SwiftUI

struct CartListRowView: View {
    let shirt: Shirt
    @EnvironmentObject var cartViewModel: CartViewModel
    var body: some View {
        VStack(alignment: .leading) {
            Text(shirt.title)
                .font(.headline)
            Text("\(String(format: "%.2f", shirt.price)) €")
                .font(.subheadline)
                .foregroundColor(.secondary)
            HStack {
                Spacer()
                Text(shirt.size.rawValue)
            }
        }
        .swipeActions {
            Button("Löschen", systemImage: "trash"){
                cartViewModel.removeShirtInCart(shirt)
            }
            .tint(.red)
        }
    }
}

#Preview {
    CartListRowView(shirt: Shirt(title: "Adidas", price: 39.99, size: .m, textColor: .blue, shirtColor: .white, quotes: .none))
        .environmentObject(CartViewModel())
        .environmentObject(ShirtsViewModel())
}

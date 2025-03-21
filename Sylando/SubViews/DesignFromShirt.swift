//
//  DesignFromShirt.swift
//  Sylando
//
//  Created by Luca Proske on 20.03.25.
//

import SwiftUI

struct DesignFromShirt: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var shirtViewModel: ShirtsViewModel
    let shirt: Shirt
    var body: some View {
        ZStack {
                ZStack {
                    Image(systemName: "tshirt.fill")
                        .font(.system(size: 200))
                        .fontWeight(.ultraLight)
                        .foregroundStyle(shirt.shirtColor)
                    if case let .quote(quote) = shirt.quotes {
                        Text(quote)
                            .font(.caption)
                            .fontWeight(.bold)
                            .frame(width: 110)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(shirt.textColor)
                    }
                }
                .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    DesignFromShirt(shirt: Shirt(title: "", price: 39.99, size: .l, textColor: .white, shirtColor: .black, quotes: .none))
        .environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}

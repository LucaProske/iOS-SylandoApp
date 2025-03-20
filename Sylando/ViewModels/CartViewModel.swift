//
//  CartViewModel.swift
//  Sylando
//
//  Created by Luca Proske on 18.03.25.
//

import Foundation

@MainActor
class CartViewModel: ObservableObject {
    @Published var cartShirts: [Shirt] = [
        .init(title: "Tommy Hilfiger", price: 69.99, size: .m),
        .init(title: "Nike", price: 49.99, size: .l),
        .init(title: "Adidas", price: 39.99, size: .s),
        .init(title: "Ralph Lauren", price: 119.99, size: .xl)
    ]
    func removeShirtInCart(_ shirt: Shirt) {
        if let index = cartShirts.firstIndex(where: {$0.id == shirt.id}) {
            cartShirts.remove(at: index)
        }
    }
    func cartShirtsRemoveAll() {
        cartShirts.removeAll()
    }
    func addShirtTocart(_ shirt: Shirt) {
        cartShirts.append(shirt)
    }
    func totalPrice() -> Double {
        var totalPrice = 0.0
        for shirt in cartShirts {
            totalPrice += shirt.price
        }
        return totalPrice
    }
    
}

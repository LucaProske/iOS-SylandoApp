//
//  CartViewModel.swift
//  Sylando
//
//  Created by Luca Proske on 18.03.25.
//

import Foundation

@MainActor
class CartViewModel: ObservableObject {
    @Published var savedShirts: [Shirt] = [
        .init(title: "Tommy Hilfiger", price: 69.99, size: .m),
        .init(title: "Nike", price: 49.99, size: .l),
        .init(title: "Adidas", price: 39.99, size: .s),
        .init(title: "Ralph Lauren", price: 119.99, size: .xl)
    ]
}

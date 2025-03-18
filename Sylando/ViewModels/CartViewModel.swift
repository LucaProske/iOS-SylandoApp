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
        .init(title: "Tommy Hilfiger", price: 69.99, size: "M"),
        .init(title: "Nike", price: 49.99, size: "L"),
        .init(title: "Adidas", price: 39.99, size: "S"),
        .init(title: "Ralph Lauren", price: 119.99, size: "L")
    ]
}

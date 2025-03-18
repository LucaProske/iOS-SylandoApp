//
//  ShirtsViewModel.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import Foundation

@MainActor
class ShirtsViewModel: ObservableObject {
    @Published var shirts: [Shirt] = [
        .init(title: "Tommy Hilfiger", price: 69.99, size: "M"),
        .init(title: "Nike", price: 49.99, size: "L"),
        .init(title: "Adidas", price: 39.99, size: "S"),
        .init(title: "Ralph Lauren", price: 119.99, size: "L"),
        .init(title: "North Face", price: 59.99, size: "XL")
    ]
    func addShirt(_ shirt: Shirt) {
        shirts.append(shirt)
    }
}

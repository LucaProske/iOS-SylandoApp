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
        .init(title: "Tommy Hilfiger", price: 69.99, size: .xs),
        .init(title: "Nike", price: 49.99, size: .xl),
        .init(title: "Adidas", price: 39.99, size: .s),
        .init(title: "Ralph Lauren", price: 119.99, size: .m),
        .init(title: "North Face", price: 59.99, size: .l)
    ]
    func addShirt(_ shirt: Shirt) {
        shirts.append(shirt)
    }
}

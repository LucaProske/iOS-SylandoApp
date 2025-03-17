//
//  Shirt.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import Foundation

struct Shirt: Identifiable {
    let id = UUID()
    let title: String
    let price: Double
    let size: String
}

//
//  Shirt.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import Foundation
import SwiftUI
struct Shirt: Identifiable {
    enum SaveQuote {
        case quote(String)
        case none
        var variantName: String {
            switch self {
            case .quote(_):
                "Zitat"
            case .none:
                "Kein Zitat"
            }
        }
    }
    var id = UUID()
    var title: String
    var price: Double
    var size: Size
    var textColor: Color
    var shirtColor: Color
    var quotes: SaveQuote
}

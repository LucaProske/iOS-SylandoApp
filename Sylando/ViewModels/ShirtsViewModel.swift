//
//  ShirtsViewModel.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import Foundation
import SwiftUI
@MainActor
class ShirtsViewModel: ObservableObject {
    private let quoteRepository = QuoteRepository()
    @Published var shirtColor: Color = .blue
    @Published var textColor: Color = .white
    
    @Published var shirts: [Shirt] = [
        .init(title: "Tommy Hilfiger", price: 69.99, size: .xs, textColor: .blue, shirtColor: .white, quotes: .none),
        .init(title: "Nike", price: 49.99, size: .xl, textColor: .blue, shirtColor: .white, quotes: .none),
        .init(title: "Adidas", price: 39.99, size: .s, textColor: .blue, shirtColor: .white, quotes: .none),
        .init(title: "Ralph Lauren", price: 119.99, size: .m, textColor: .blue, shirtColor: .white, quotes: .none),
        .init(title: "North Face", price: 59.99, size: .l, textColor: .blue, shirtColor: .white, quotes: .none)
    ]
    @Published var quote: Quote?
    @Published var saveQuote: Shirt.SaveQuote?
    func addShirt(_ shirt: Shirt) {
        shirts.append(shirt)
    }
    func deleteShirt(_ shirt: Shirt) {
        guard let index = shirts.firstIndex(where: { $0.id == shirt.id}) else {return}
        shirts.remove(at: index)
    }
    func fetchQuote() {
        Task {
            do {
                if let  quote = try await quoteRepository.getQouteApi() {
                    self.quote = quote
                    self.saveQuote = .quote(quote.text)
                }
                
            } catch let error as HTTPError {
                print(error.message)
            } catch {
                print(error)
            }
        }
    }
}

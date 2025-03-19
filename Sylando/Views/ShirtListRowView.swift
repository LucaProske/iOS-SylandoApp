//
//  ShirtListRowView.swift
//  Sylando
//
//  Created by Luca Proske on 19.03.25.
//

import SwiftUI

struct ShirtListRowView: View {
    let shirt: Shirt
    @ObservedObject var shirtsViewModel: ShirtsViewModel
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
                    shirtsViewModel.deleteShirt(shirt)
                }
                .tint(.red)
            }
    }
}


#Preview {
    ShirtListRowView(shirt: Shirt(title: "Adidas", price: 39.99, size: .l), shirtsViewModel: ShirtsViewModel())
}

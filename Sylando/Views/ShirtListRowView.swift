//
//  ShirtListRowView.swift
//  Sylando
//
//  Created by Luca Proske on 19.03.25.
//

import SwiftUI

struct ShirtListRowView: View {
    let shirt: Shirt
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
//            .padding()
    }
}


#Preview {
    ShirtListRowView(shirt: Shirt(title: "Adidas", price: 39.99, size: .l))
}

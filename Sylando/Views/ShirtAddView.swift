//
//  ShirtAddView.swift
//  Sylando
//
//  Created by Luca Proske on 18.03.25.
//

import SwiftUI

struct ShirtAddView: View {
    @State private var title: String = ""
    @State private var size: Size = .m
    @State private var price: Double = 0
    @ObservedObject var shirtsViewModel: ShirtsViewModel
    var body: some View {
        NavigationStack {
            Form {
                Button("Zitat generieren", systemImage: "quote.bubble"){
                    
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .buttonStyle(.borderedProminent)
                .cornerRadius(8)
                TextField("Titel", text: $title)
                TextField("Preis", value: $price , formatter: NumberFormatter())
                    .keyboardType(.decimalPad)
                Picker("Größe", selection: $size){
                    ForEach(Size.allCases) { size in
                        Text(size.title).tag(size)
                    }
                }
            }
            .navigationTitle("Neues T-Shirt")
        }
    }
}

#Preview {
    ShirtAddView(shirtsViewModel: ShirtsViewModel())
}

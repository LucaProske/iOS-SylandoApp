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
    @EnvironmentObject var shirtsViewModel: ShirtsViewModel
    @Binding var isPresented: Bool
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Button("Zitat generieren", systemImage: "quote.bubble"){
                        
                    }
                    .foregroundStyle(.blue)
                    .frame(maxWidth: .infinity)
                }
                TextField("Titel", text: $title)
                TextField("Preis", value: $price , formatter: NumberFormatter())
                    .keyboardType(.decimalPad)
                Picker("Größe", selection: $size){
                    ForEach(Size.allCases) { size in
                        Text(size.title).tag(size)
                    }
                }
                Section{
                    Button("Speichern"){
                  
                    }
                }
            }
            .navigationTitle("Neues T-Shirt")
        }
    }
    private func addShirt() {
        let newShirt = Shirt(title: title, price: price, size: size)
        isPresented.toggle()
    }
}

#Preview {
    ShirtAddView(isPresented: .constant(false))
        .environmentObject(ShirtsViewModel())
}

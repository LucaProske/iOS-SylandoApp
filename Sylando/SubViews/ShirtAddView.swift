//
//  ShirtAddView.swift
//  Sylando
//
//  Created by Luca Proske on 18.03.25.
//

import SwiftUI
import SwiftUI
struct ShirtAddView: View {
    
    @State private var title: String = ""
    @State private var size: Size = .m
    @State private var price: Double = 0
    @State private var newQuote: String = ""
    @EnvironmentObject var shirtsViewModel: ShirtsViewModel
    @Binding var isPresented: Bool
    @State private var shirtColor: Color = .blue
    @State private var textColor: Color = .white
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if let quote = shirtsViewModel.quote {
                        ZStack {
                            Image(systemName: "tshirt.fill")
                                .font(.system(size: 200))
                                .fontWeight(.ultraLight)
                                .foregroundStyle(shirtColor)
                            
                            Text(quote.text)
                                .font(.caption)
                                .fontWeight(.bold)
                                .frame(width: 110)
                                .foregroundStyle(textColor)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        ColorPicker("T-Shirt Farbe ändern", selection: $shirtColor)
                        ColorPicker("Text Farbe ändern", selection: $textColor)
                    }
                    Button("Zitat generieren", systemImage: "quote.bubble"){
                        shirtsViewModel.fetchQuote()
                        
                    }
                    .buttonStyle(.borderedProminent)
                    .foregroundStyle(.white)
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
                        let newShirt = Shirt(title: title, price: price, size: size, textColor: textColor, shirtColor: shirtColor,quotes: shirtsViewModel.saveQuote ?? .none)
                        shirtsViewModel.addShirt(newShirt)
                        isPresented.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Neues T-Shirt")
        }
    }
}

#Preview {
    ShirtAddView(isPresented: .constant(false))
        .environmentObject(ShirtsViewModel())
}

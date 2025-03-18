//
//  NavigatorView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct NavigatorView: View {
    @StateObject private var shirtsViewModel = ShirtsViewModel()
    var body: some View {
        TabView{
            Tab("T-Shirts", systemImage: "tshirt"){
                ShirtListView(shirtsViewModel: shirtsViewModel)
            }
            Tab("Einkaufswagen", systemImage: "cart") {
                CartView()
            }
        }
    }
}

#Preview {
    NavigatorView()
}

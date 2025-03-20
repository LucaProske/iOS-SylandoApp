//
//  NavigatorView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct NavigatorView: View {
    var body: some View {
        TabView{
            Tab("T-Shirts", systemImage: "tshirt"){
                NavigationStack {
                    ShirtListView()
                }
            }
            Tab("Einkaufswagen", systemImage: "cart") {
                NavigationStack {
                    CartView()
                }
                .background (
                    Image("background")
                        .resizable()
                        .edgesIgnoringSafeArea(.all)
                )
            }
        }
    }
}

#Preview {
    NavigatorView()
        .environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}

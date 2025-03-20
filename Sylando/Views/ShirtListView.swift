//
//  ShirtListView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct ShirtListView: View {
    @EnvironmentObject var shirtsViewModel: ShirtsViewModel
//    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showShirtAddSheet: Bool = false
    
    var body: some View {
            NavigationStack {
                List(shirtsViewModel.shirts) { shirt in
                    ShirtListRowView(shirt: shirt)
                }
                .scrollContentBackground(.hidden)
                .listStyle(.grouped)
                .navigationTitle("T-Shirts")
                .toolbar {
                    Button("", systemImage: "plus") {
                        showShirtAddSheet.toggle()
                    }
                }
                .sheet(isPresented: $showShirtAddSheet) {
                    ShirtAddView(isPresented: $showShirtAddSheet)
                        .presentationDragIndicator(.visible)
                        .presentationDetents([.large])
                }
            }
    }
}

#Preview {
    ShirtListView()
        .environmentObject(ShirtsViewModel())
}

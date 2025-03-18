//
//  ShirtListView.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct ShirtListView: View {
    @ObservedObject var shirtsViewModel: ShirtsViewModel
    var body: some View {
        NavigationStack {
            List {
                ForEach(shirtsViewModel.shirts) { shirt in
                    Text(shirt.title)
                }
            }
            .navigationTitle("T-Shirts")
        }
    }
}

//#Preview {
//    ShirtListView(shirtsViewModel: ShirtsViewModel())
//}

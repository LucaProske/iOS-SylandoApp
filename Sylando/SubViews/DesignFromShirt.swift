//
//  DesignFromShirt.swift
//  Sylando
//
//  Created by Luca Proske on 20.03.25.
//

import SwiftUI

struct DesignFromShirt: View {
    @EnvironmentObject var shirtsViewModel: ShirtsViewModel
//    @Binding var shirtColor: Color
//    @Binding var textColor: Color
    var body: some View {
        ZStack {
                ZStack {
                    Image(systemName: "tshirt.fill")
                        .font(.system(size: 200))
                        .fontWeight(.ultraLight)
//                        .foregroundStyle(shirtColor)
                    if let quote = shirtsViewModel.quote {
                        Text(quote.text)
                            .font(.caption)
                            .fontWeight(.bold)
                            .frame(width: 110)
                            .multilineTextAlignment(.center)
//                            .foregroundStyle(textColor)
                    }
                }
                .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    DesignFromShirt()
        .environmentObject(ShirtsViewModel())
}

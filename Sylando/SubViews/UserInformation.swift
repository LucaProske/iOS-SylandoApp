//
//  UserInformation.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct UserInformation: View {
    @State private  var userName: String = ""
    @State private var userEmail: String = ""
    @State private var userAdress: String = ""
    @State private var userCity: String = ""
    @State private var userCardnummber: String = ""
    @State private var userCardholder: String = ""
    @State var showPaymentSheet = false
    @State private var user: User?
    @EnvironmentObject var cartViewModel: CartViewModel
    var body: some View {
        NavigationStack{
            Form {
                Section("Benutzerdaten") {
                    TextField("Name", text: $userName)
                    TextField("Email", text: $userEmail)
                        .keyboardType(.emailAddress)
                    TextField("Adresse", text: $userAdress)
                    TextField("Stadt", text: $userCity)
                }
                Spacer()
                    .frame(height: 50)
                Section("Kontodaten") {
                    TextField("Karteninhaber", text: $userCardholder)
                    TextField("Iban",text: $userCardnummber)
                }
            }
            .formStyle(.columns)
            .textFieldStyle(.roundedBorder)
            .padding()
            VStack{
                Button("Speichern & Bezahlen") {
                    user = User(name: userName, email: userEmail, adress: userAdress, city: userCity, cardHolder: userCardholder, cardNumber: userCardnummber)
                    showPaymentSheet.toggle()
                    cartViewModel.cartShirts.removeAll()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .sheet(isPresented: $showPaymentSheet) {
            if let user = user {
                PaymentSheet(user: user)
            }
        }
    }
}

#Preview {
    UserInformation()
        .environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}

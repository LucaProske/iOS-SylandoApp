//
//  UserInformation.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import SwiftUI

struct UserInformation: View {
    @State private var userName: String = ""
    @State private var userEmail: String = ""
    @State private var userAdress: String = ""
    @State private var userCity: String = ""
    @State private var userCardnummber: String = ""
    @State private var userCardholder: String = ""
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var user: User = User(name: "", email: "", adress: "", city: "", cardHolder: "", cardNumber: "")
    @State private var showSuccesPayment = false
    
    var body: some View {
        NavigationStack {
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
                Spacer()
                    .frame(height: 50)
                Section{
                    NavigationLink(destination: SuccesPaymentView(user: User(name: userName, email: userEmail, adress: userAdress, city: userCity, cardHolder: userCardholder, cardNumber: userCardnummber))){
                        Text("Speichern & Bezahlen")
                            .tint(.white)
                    }
                    .background {
                        RoundedRectangle(cornerRadius: 15.0)
                            .fill(Color.blue)
                            .frame(width: 190, height: 40)
                    }
                }
            }
            .formStyle(.columns)
            .textFieldStyle(.roundedBorder)
            .padding()
        }
    }
}
#Preview {
    UserInformation()
        .environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}

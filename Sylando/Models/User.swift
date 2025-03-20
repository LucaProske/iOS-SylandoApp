//
//  User.swift
//  Sylando
//
//  Created by Luca Proske on 17.03.25.
//

import Foundation

struct User: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var email: String
    var adress: String
    var city: String
    var cardHolder: String
    var cardNumber: String
}

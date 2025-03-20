//
//  Quote.swift
//  Sylando
//
//  Created by Luca Proske on 20.03.25.
//

import Foundation

struct Quote: Codable, Identifiable {
    var id: String
    var author: String
    var text: String
}

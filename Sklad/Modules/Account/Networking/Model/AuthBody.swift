//
//  AuthBody.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

struct AuthBody: Codable {
    let email: String
    let password: String
}

struct TelegramBody: Codable {
    let telegram: String
}

struct Token: Codable {
    let token: String
}

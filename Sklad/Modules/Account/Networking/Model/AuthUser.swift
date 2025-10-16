//
//  User.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

struct AuthUser: Codable {
    let accessToken: String
    let refreshToken: String
    let message: String
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
        case message
    }
    
    func getTokensInfo() -> TokensInfo {
        return TokensInfo(accessToken: accessToken, refreshToken: refreshToken)
    }
}

struct UserInfoBody: Codable {
    let profession: String
    let description: String
}

struct MessageResponce: Codable {
    let message: String
}

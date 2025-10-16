
//
//  TokensInfo.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

struct TokensInfo: Codable {
    let accessToken: String
    let refreshToken: String
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}

//
//  ErrorResponse.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

struct ErrorResponse: Codable {
    let code: Int
    let detail: String
    
    enum CodingKeys: String, CodingKey {
        case code
        case detail
    }
    
    func isAuth() -> Bool {
        return Errors.isAuthError(err: detail)
    }
}

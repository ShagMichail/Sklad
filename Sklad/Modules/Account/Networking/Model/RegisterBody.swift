//
//  RegisterBody.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

struct RegisterBody: Codable {
    let firstName: String
    let lastName: String
    let number: String
    let email: String
    let password: String
    
    enum CodingKeys: String, CodingKey {
        case firstName = "first_name"      // Изменяем имя на first_name
        case lastName = "last_name"        // Изменяем имя на last_name
        case number = "phone_number" // Изменяем имя на phone_number
        case email
        case password
    }
}

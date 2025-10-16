//
//  Users.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

// Модель для user_info
struct UserInfo: Codable {
    let description: String
    let id: Int
    let createdAt: String
    let profession: String
    let updatedAt: String

    // Используем ключи для соответствия с JSON
    enum CodingKeys: String, CodingKey {
        case description
        case id
        case createdAt = "created_at"
        case profession
        case updatedAt = "updated_at"
    }
}

// Модель для user_friend
struct UserFriends: Codable {
    let friendsData: [Friend]
    let id: Int
    let createdAt: String
    let updatedAt: String

    // Используем ключи для соответствия с JSON
    enum CodingKeys: String, CodingKey {
        case friendsData = "friends_data"
        case id
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct UserFriendsFromTg: Codable {
    let friendsData: [Friend]

    // Используем ключи для соответствия с JSON
    enum CodingKeys: String, CodingKey {
        case friendsData = "friends_data"
    }
}

struct Friend: Codable {
    let telegram: String
    let profession: String
    let circle: String
    // Используем ключи для соответствия с JSON
    enum CodingKeys: String, CodingKey {
        case telegram
        case profession
        case circle = "degree_of_proximity"
    }
}

// Основная модель пользователя
struct UserCodable: Codable {
    let firstName: String
    let email: String
    let isUser:  Bool
    let userInfoID: Int
    let createdAt: String
    let lastName: String
    let phoneNumber: String
    let id: Int
    let password: String
    let isHr: Bool
    let isAdmin: Bool
    let isSuperAdmin: Bool
    let updatedAt: String
    let userInfo: UserInfo
    let userFriends: UserFriends

    // Используем ключи для соответствия с JSON
    enum CodingKeys: String, CodingKey {
        case firstName = "first_name"
        case email
        case isUser = "is_user"
        case userInfoID = "user_info_id"
        case createdAt = "created_at"
        case lastName = "last_name"
        case phoneNumber = "phone_number"
        case id
        case password
        case isHr = "is_hr"
        case isAdmin = "is_admin"
        case isSuperAdmin = "is_super_admin"
        case updatedAt = "updated_at"
        case userInfo = "user_info"
        case userFriends = "user_friends"
    }
}

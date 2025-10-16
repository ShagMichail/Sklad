//
//  UserModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

// Модель для user_info
struct UserModel: Equatable {
    let firstName: String
    let lastName: String
    let id: Int
    
    static func == (lhs: UserModel, rhs: UserModel) -> Bool {
        lhs.id == rhs.id &&
        lhs.firstName == rhs.firstName &&
        lhs.lastName == rhs.lastName
    }
}

struct UserInfoModel: Equatable {
    let firstName: String
    let email: String
    let isUser:  Bool
    let userInfoID: Int
    let lastName: String
    let phoneNumber: String
    let id: Int
    let descriptionInfo: String
    let idInfo: Int
    let professionInfo: String
    
    static func == (lhs: UserInfoModel, rhs: UserInfoModel) -> Bool {
        lhs.id == rhs.id &&
        lhs.firstName == rhs.firstName &&
        lhs.email == rhs.email &&
        lhs.isUser == rhs.isUser &&
        lhs.userInfoID == rhs.userInfoID &&
        lhs.lastName == rhs.lastName &&
        lhs.phoneNumber == rhs.phoneNumber &&
        lhs.idInfo == rhs.idInfo &&
        lhs.descriptionInfo == rhs.descriptionInfo &&
        lhs.professionInfo == rhs.professionInfo
    }
}

struct UserFriendModel: Equatable {
    let tg: String
    let profession: String
    let circle:  String
    
    static func == (lhs: UserFriendModel, rhs: UserFriendModel) -> Bool {
        lhs.tg == rhs.tg &&
        lhs.profession == rhs.profession &&
        lhs.circle == rhs.circle
    }
}

//
//  UserFriendModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 27.02.2025.
//

import Foundation

struct UserFriend: Equatable {
    let tg: String
    let profession: String
    let circle:  String
    var add: Bool
    
    static func == (lhs: UserFriend, rhs: UserFriend) -> Bool {
        lhs.tg == rhs.tg &&
        lhs.profession == rhs.profession &&
        lhs.circle == rhs.circle &&
        lhs.add == rhs.add
    }
}

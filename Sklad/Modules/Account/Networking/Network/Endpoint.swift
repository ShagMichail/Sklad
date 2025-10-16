//
//  Endpoint.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

enum Endpoint {
    
    static let baseURL: String  = "http://127.0.0.1:8000/"

    case register
    case login
    case logout
    case userInformation
    case updateUserInfo
    case refreshTokens
    case getDevelopers
    case safeTelegram
    case getTelegramFriends
    case getTelegramFriendsFile
    case safeTelegramFriends
    
    func path() -> String {
        switch self {
        case .register:
            return "auth/register/"
        case .login:
            return "auth/login/"
        case .logout:
            return "auth/logout/"
        case .userInformation:
            return "auth/me/"
        case .updateUserInfo:
            return "auth/update_user_info/"
        case .refreshTokens:
            return "api/refresh_tokens"
        case .getDevelopers:
            return "api/get_devs"
        case .safeTelegram:
            return "auth/user_friend/safe_tg/"
        case .getTelegramFriendsFile:
            return "auth/user_friend/file_availability/"
        case .getTelegramFriends:
            return "auth/user_friend/from_tg/"
        case .safeTelegramFriends:
            return "auth/user_friend/safe_friends/"
        }
    }
    
    var absoluteURL: URL {
        URL(string: Endpoint.baseURL + self.path())!
    }
}

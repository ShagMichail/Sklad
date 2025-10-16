//
//  TelegramViewModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 26.02.2025.
//

import Foundation

class TelegramViewModel {
    typealias TelegramNameCompletion = (Bool, String?) -> Void
    typealias TelegramFriendsCompletion = (Bool, [UserFriendModel]?, String?) -> Void
    typealias LoginCompletion = (Bool, String?) -> Void
    typealias InformationCompletion = (Bool, UserModel?, UserInfoModel?,  [UserFriendModel]?) -> Void
    
    var showAuthContainer = true
    
    init() {
        let accessToken = UserDefaultsWorker.shared.getAccessToken()
        print(accessToken)
        if !accessToken.token.isEmpty {//&& refreshToken.expiresAt > Date().timestampMillis() {
            showAuthContainer = false
        }
    }
    
    func safeTelegram(telegram: String, completion: @escaping TelegramNameCompletion) {
        print("safeTelegram called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.safeTelegram(telegram: TelegramBody(telegram: telegram)) { [self] result in
                print("safeTelegram response: \(result)")
                // запустить аниацию загрузки
                switch result {
                case .success(let user):
                    self.showAuthContainer = false
                    completion(true, nil)
                case .serverError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                case .networkError(_):
                    completion(false, nil)
                case .authError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                }
            }
        }
    }
    
    func getTelegramFriends(completion: @escaping TelegramFriendsCompletion) {
        print("getTelegramFriends called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.getTelegramFriends { [self] result in
                print("getTelegramFriends response: \(result)")
                // запустить аниацию загрузки
                switch result {
                case .success(let users):
                    self.showAuthContainer = false
                    var userFriends: [UserFriendModel] = []
                    for item in users.friendsData {
                        userFriends.append(UserFriendModel(tg: item.telegram, profession: item.profession, circle: item.circle))
                    }
                    completion(true, userFriends, nil)
                case .serverError(let err):
                    completion(false, nil, Errors.messageFor(err: err.detail))
                case .networkError(_):
                    completion(false, nil, nil)
                case .authError(let err):
                    completion(false, nil, Errors.messageFor(err: err.detail))
                }
            }
        }
    }
    
    func getTelegramFriendsFile(completion: @escaping TelegramNameCompletion) {
        print("getTelegramFriendsFile called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.getTelegramFriendsFile { [self] result in
                print("getTelegramFriendsFile response: \(result)")
                // запустить аниацию загрузки
                switch result {
                case .success(let message):
                    self.showAuthContainer = false
                    completion(true, message.message)
                case .serverError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                case .networkError(_):
                    completion(false, nil)
                case .authError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                }
            }
        }
    }
    
    func safeTelegramFriends(telegramFriends: [Friend], completion: @escaping TelegramNameCompletion) {
        print("safeTelegramFriends called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.safeTelegramFriends(telegramFriends: UserFriendsFromTg(friendsData: telegramFriends)) { [self] result in
                print("safeTelegramFriends response: \(result)")
                // запустить аниацию загрузки
                switch result {
                case .success(_):
                    self.showAuthContainer = false
//                    var userFriends: [UserFriendModel] = []
//                    for item in users.friendsData {
//                        userFriends.append(UserFriendModel(tg: item.telegram, profession: item.profession, circle: item.circle))
//                    }
                    completion(true, nil)
                case .serverError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                case .networkError(_):
                    completion(false, nil)
                case .authError(let err):
                    completion(false, Errors.messageFor(err: err.detail))
                }
            }
        }
    }
}

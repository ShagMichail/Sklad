//
//  LoginViewModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation

class AccountViewModel {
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
    
    func logout(completion: @escaping LoginCompletion) {
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.logout { [self] result in
                print("login response: \(result)")
                // запустить аниацию загрузки
                switch result {
                case .success(_):
                    self.showAuthContainer = true
                    UserDefaultsWorker.shared.dropTokens()
                    Requester.shared.dropTokens()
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
    
    func login(login: String, password: String, completion: @escaping LoginCompletion) {

        print("login called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.login(authBody: AuthBody(email: login, password: password)) { [self] result in
                print("login response: \(result)")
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
    
    func updateUserInfo(profession: String, description: String, completion: @escaping LoginCompletion) {

        print("login called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.updateUserInfo(authBody: UserInfoBody(profession: profession, description: description)) { [self] result in
                print("login response: \(result)")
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
    
    func register(firstName: String,
                  lastName: String,
                  number: String,
                  email: String,
                  password: String,
                  completion: @escaping LoginCompletion) {
        print("register called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.register(registerBody: RegisterBody(firstName: firstName, lastName: lastName, number: number, email: email, password: password)) { [self] result in
                print("register response: \(result)")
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
    
    func getMeInformation(completion: @escaping InformationCompletion) {
        print("get devs called")
        DispatchQueue.global(qos: .userInitiated).async {
            Requester.shared.getMeInformation { [self] result in
                print("get devs response: \(result)")

                switch result {
                case .success(let devs):

                    let user = UserModel(firstName: devs.firstName, lastName: devs.lastName, id: devs.id)
                    let userInfo = UserInfoModel(firstName: devs.firstName, email: devs.email, isUser: devs.isUser, userInfoID: devs.userInfoID, lastName: devs.lastName, phoneNumber: devs.phoneNumber, id: devs.id, descriptionInfo: devs.userInfo.description, idInfo: devs.userInfo.id, professionInfo: devs.userInfo.profession)
                    
                    var userFriends: [UserFriendModel] = []
                    for item in devs.userFriends.friendsData {
                        userFriends.append(UserFriendModel(tg: item.telegram, profession: item.profession, circle: item.circle))
                    }
                    
                    completion(true, user, userInfo, userFriends)

                case .serverError(let err):
//                    withAnimation {
//                        devsProgress = .error
//                    }
//                    alert = IdentifiableAlert.buildForError(id: "devs_server_err", message: Errors.messageFor(err: err.message))
                    print()
                    completion(false, nil, nil, nil)
                case .networkError(_):
//                    withAnimation {
//                        devsProgress = .error
//                    }
//                    alert = IdentifiableAlert.networkError()
                    print()
                    completion(false, nil, nil, nil)
                case .authError(let err):
//                    withAnimation {
                        self.showAuthContainer = true
//                    }
                    print()
                    completion(false, nil, nil, nil)
                }
            }
        }
    }
}

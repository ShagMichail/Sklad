//
//  AccountVC.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit

enum Item: Equatable {
    case typeUser(UserModel)
    case typeUsersInfo(UserInfoModel)
    case typeUserFriends
    case typeUserFriend(UserFriendModel)
}

final class AccountVC: UIViewController {
    
//    lazy var contentView = AccountView(delegate: self)
    
    private lazy var contentView = AccountView(delegate: self, headerModel: HeaderViewModel(text: "Аккаунт", font: .systemFont(ofSize: 30), background: nil, delegate: nil, removeLeftButton: true, removeRightButton: true))
    private var viewModel = AccountViewModel()
    private var user: UserModel?
    private var currentUserInfoModel: UserInfoModel?
    
    private var items: [Item] = []
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if viewModel.showAuthContainer {
            contentView.entranceView.isHidden = false
            contentView.collectionView.isHidden = true
        } else {
            contentView.entranceView.isHidden = true
            contentView.collectionView.isHidden = false
            setupModel()
        }
        
        setupNavBar()
        setupTabBar()
        setupElement()
        sendVerificationMail()
    }
    
    private func setupModel() {
        viewModel.getMeInformation { success, user, userInfo, userFriends in
            if let user = user, let userInfo = userInfo, let userFriends = userFriends, success {
                if self.items.contains(.typeUser(user)) {
                    self.items.removeAll()
                }
                self.items.append(.typeUser(user))
                self.items.append(.typeUsersInfo(userInfo))
                if userFriends.isEmpty {
                    self.items.append(.typeUserFriends)
                } else {
                    for item in userFriends {
                        self.items.append(.typeUserFriend(item))
                    }
                }
                self.contentView.collectionView.reloadData()
            } else if !success {
                self.contentView.entranceView.isHidden = false
                self.contentView.collectionView.isHidden = true
            }
        }
    }
    
    private func setupNavBar() {
        navigationController?.navigationBar.isHidden = true
    }
    
    private func setupTabBar() {
        self.tabBarController?.tabBar.isHidden = false
    }

    override func loadView() {
        view = contentView
    }
    
    private func setupElement() {
        contentView.entranceView.delegate = self
    }
    
    func sendVerificationMail() {
//        contentView.entranceView.isHidden = false
//        contentView.userView.isHidden = true
    }
}


extension AccountVC: AccountViewDelegate {
        
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
    
        return items.count
    }

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let item = items[indexPath.item]
        
        switch item {
        case .typeUser(let data):
            guard let userCell = collectionView.dequeueReusableCell(withReuseIdentifier: UserCell.identifire, for: indexPath) as? UserCell else { return UICollectionViewCell() }
            // Настройка ячейки с данными data
            userCell.configure(user: data)
            userCell.delegate = self
            return userCell
            
        case .typeUsersInfo(let data):
            guard let userInfoCell = collectionView.dequeueReusableCell(withReuseIdentifier: UserInfoCell.identifire, for: indexPath) as? UserInfoCell else { return UICollectionViewCell() }
            // Настройка ячейки с данными data
            userInfoCell.configure(user: data)
            userInfoCell.delegate = self
            userInfoCell.layoutIfNeeded()
            userInfoCell.setNeedsLayout()
            currentUserInfoModel = data
            return userInfoCell
        case .typeUserFriend(let data):
            guard let userFriendCell = collectionView.dequeueReusableCell(withReuseIdentifier: UserFriendCell.identifire, for: indexPath) as? UserFriendCell else { return UICollectionViewCell() }
            // Настройка ячейки с данными data
            userFriendCell.configure(user: data)
            //            userFriendCell.delegate = self
            //            userFriendCell.layoutIfNeeded()
            //            userFriendCell.setNeedsLayout()
            //            currentUserInfoModel = data
            return userFriendCell
        case .typeUserFriends:
            guard let userFriendsCell = collectionView.dequeueReusableCell(withReuseIdentifier: UserFriendsCell.identifire, for: indexPath) as? UserFriendsCell else { return UICollectionViewCell() }
            // Настройка ячейки с данными data
//            userFriendCell.configure(user: data)
            userFriendsCell.delegate = self
            //            userFriendCell.layoutIfNeeded()
            //            userFriendCell.setNeedsLayout()
            //            currentUserInfoModel = data
            return userFriendsCell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .init(top: 15, left: 0, bottom: 25, right: 0)
    }
    

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let referenceHeight: CGFloat = 100
        let referenceWidth = collectionView.safeAreaLayoutGuide.layoutFrame.width - 40
        return CGSize(width: referenceWidth, height: referenceHeight)
    }
}

extension AccountVC: EntranceViewProtocol {
    
    func didTapButton() {
        let rootVC = LoginVC(viewModel: viewModel)
        navigationController?.pushViewController(rootVC, animated: true)
    }
}

extension AccountVC: UserFriendsCellProtocol {
    func didTapAddButton() {
        let rootVC = TelegramVC()
        navigationController?.pushViewController(rootVC, animated: true)
    }
}

extension AccountVC: UserInfoCellProtocol {
    func didTapEditButton() {
        guard let userInfo = currentUserInfoModel else { return }
        let rootVC = EditVC(viewModel: viewModel, userInfo: userInfo)
        navigationController?.pushViewController(rootVC, animated: true)
    }
}


extension AccountVC: UserCellProtocol {
    func didTapExitButton() {
        viewModel.logout() { _, _ in
            if self.viewModel.showAuthContainer {
                self.items.removeAll()
                self.contentView.entranceView.isHidden = false
                self.contentView.collectionView.isHidden = true
            } else {
                self.contentView.entranceView.isHidden = true
                self.contentView.collectionView.isHidden = false
            }
        }
    }
}

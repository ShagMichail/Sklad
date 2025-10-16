//
//  TelegramVC.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//

import UIKit

enum ItemTg: Equatable {
    case typeFriendInfo
    case typeFriend(UserFriend)
    case typeFriendAdd
}

class TelegramVC: UIViewController {
    private lazy var contentView = TelegramView(delegate: self, delegateCollection: self)
    private var viewModel = TelegramViewModel()
    private var items: [ItemTg] = []
    private var resultItems: [Friend] = []
    
    override func loadView() {
        view = contentView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavBar()
        setupTabBar()
    }
    
    private func setupNavBar() {
        navigationController?.navigationBar.isHidden = true
    }
    
    private func setupTabBar() {
        self.tabBarController?.tabBar.isHidden = true
    }
}

extension TelegramVC: TelegramViewDelegate {
    func didTapBackButton() {
        navigationController?.popViewController(animated: true)
    }
    
    func submitData(telegram: String, completion: @escaping (Bool, String?) -> Void) {
        let telegram = telegram.replacingOccurrences(of: "@", with: "")
        viewModel.safeTelegram(telegram: telegram) { success, errorMessage in
            if success {
                completion(true, nil)
            }
        }
    }
    
    func openTelegram(completion: @escaping (Bool) -> Void) {

        let appUrlString = "tg://resolve?domain=shiga_friends_bot" // Замените на имя пользователя вашего бота или чата
        let webUrlString = "https://web.telegram.org/k/#@shiga_friends_bot"
        
        if let appUrl = URL(string: appUrlString) {
            if UIApplication.shared.canOpenURL(appUrl) {
                UIApplication.shared.open(appUrl, options: [:], completionHandler: nil)
            } else {
                // Если Telegram не установлен, открываем веб-версию
                if let webUrl = URL(string: webUrlString) {
                    UIApplication.shared.open(webUrl, options: [:], completionHandler: nil)
                }
            }
        }
        loadFriend() { success in
            if success {
                completion(true)
            }
        }
    }
    
    func loadFriend(completion: @escaping (Bool) -> Void) {
        viewModel.getTelegramFriendsFile { success, message in
            if message == "Файла нет!" {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { // Задержка 2 секунды
                    self.loadFriend(completion: completion) // Повторный вызов функции
                }
            } else if message == "Файл есть!" {
                self.viewModel.getTelegramFriends { success, friends, errorMessage in
                    if success {
                        guard let friends = friends else { return completion(false) }
                        self.items.append(.typeFriendInfo)
                        for item in friends {
                            self.items.append(.typeFriend(UserFriend(tg: item.tg, profession: item.profession, circle: item.circle, add: false)))
                        }
                        self.items.append(.typeFriendAdd)
                        self.contentView.telegramFriendsView.collectionView.reloadData()
                        completion(true)
                    } else {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { // Задержка 2 секунды
                            self.openTelegram(completion: completion) // Повторный вызов функции
                        }
                    }
                }
            }
        }
    }
}


extension TelegramVC: UserFriendsViewViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let item = items[indexPath.item]
        
        switch item {
        case .typeFriend(let data):
            guard let friendCell = collectionView.dequeueReusableCell(withReuseIdentifier: UserFriendsFromTgCell.identifire, for: indexPath) as? UserFriendsFromTgCell else { return UICollectionViewCell() }
            // Настройка ячейки с данными data
            friendCell.configure(user: data, tag: indexPath.item)
            friendCell.delegate = self
            return friendCell
            
        case .typeFriendInfo:
            guard let friendInfoCell = collectionView.dequeueReusableCell(withReuseIdentifier: FriendInfoMessageCell.identifire, for: indexPath) as? FriendInfoMessageCell else { return UICollectionViewCell() }
            friendInfoCell.configure(info: "Выставите для каждого найденного друга его проффессию и круг общения.\nЕсли хотите удалить - нажмите \"Удалить\".\nЕсли хотите добавить - нажмите \"Добавить\".\nКак только выставите все, нажмите \"Добавить друзей\" в самом низу!")
            return friendInfoCell
            
        case .typeFriendAdd:
            guard let friendResultCell = collectionView.dequeueReusableCell(withReuseIdentifier: FriendMessageCell.identifire, for: indexPath) as? FriendMessageCell else { return UICollectionViewCell() }
            friendResultCell.configure(info: "Если вдруг Вы никого не добавили, то список будет пуст :(")
            friendResultCell.delegate = self
            return friendResultCell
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

extension TelegramVC: UserFriendsFromTgCellProtocol {
    func didTapDeleteFriendButton(_ sender: UIButton) {
        let index = sender.tag
        items.remove(at: index)
        
        contentView.telegramFriendsView.collectionView.performBatchUpdates({
            contentView.telegramFriendsView.collectionView.deleteItems(at: [IndexPath(item: index, section: 0)])
        }, completion: nil)
    }
    
    func didTapAddFriendButton(telegram: String, profession: String, circle: String, _ sender: UIButton) {
        let indexPath = IndexPath(item: sender.tag, section: 0)
        if telegram.isEmpty || profession.isEmpty || circle.isEmpty {
            let alert = UIAlertController(title: "Ошибка", message: "Нельзя оставить поля пустыми!", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "ОК", style: .cancel))
            self.present(alert, animated: true, completion: nil)
        } else {
            if case .typeFriend(var userFriend) = items[indexPath.item] {
                userFriend.add = true
                items[indexPath.item] = .typeFriend(userFriend)
            }
            contentView.telegramFriendsView.collectionView.performBatchUpdates({
                contentView.telegramFriendsView.collectionView.reconfigureItems(at: [indexPath])
            }, completion: nil)
            resultItems.append(Friend(telegram: telegram, profession: profession, circle: circle))
        }
    }
}

extension TelegramVC: FriendMessageCellProtocol {
    func didTapAddButton() {
        viewModel.safeTelegramFriends(telegramFriends: resultItems) { seccess, message in
            if seccess {
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}

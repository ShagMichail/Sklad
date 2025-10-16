//
//  UserFriendsView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 26.02.2025.
//

import UIKit

protocol UserFriendsViewViewDelegate: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
}

final class UserFriendsView: UIView {
    
    weak var delegate: UserFriendsViewViewDelegate?
    
    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let collection = UICollectionView(frame: .init(), collectionViewLayout: layout)
        collection.showsHorizontalScrollIndicator = false
        collection.showsVerticalScrollIndicator = false
        return collection
    }()

    required init() {
        super.init(frame: .zero)
        setupCollectionView()
        addSubviews()
        makeConstraints()
        setupElement()
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupElement() {
//        entranceView.isHidden = true
//        collectionView.isHidden = true
    }
    
    private func addSubviews() {
        addSubview(collectionView)
    }
    
    private func setupCollectionView(){
        collectionView.register(UserFriendsFromTgCell.self, forCellWithReuseIdentifier: UserFriendsFromTgCell.identifire)
        collectionView.register(FriendMessageCell.self, forCellWithReuseIdentifier: FriendMessageCell.identifire)
        collectionView.register(FriendInfoMessageCell.self, forCellWithReuseIdentifier: FriendInfoMessageCell.identifire)
        (collectionView.collectionViewLayout as! UICollectionViewFlowLayout).estimatedItemSize = UICollectionViewFlowLayout.automaticSize
    }
    
    func configure(delegate: UserFriendsViewViewDelegate?) {
        self.delegate = delegate
        collectionView.dataSource = delegate
        collectionView.delegate = delegate
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        collectionView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.left.equalTo(safeAreaLayoutGuide)//.offset(20)
            $0.bottom.equalTo(self) //.offset(-20)
            $0.right.equalTo(0)//.offset(-20)
        }
    }
}


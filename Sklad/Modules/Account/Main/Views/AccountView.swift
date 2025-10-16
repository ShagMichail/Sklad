//
//  AccountView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol AccountViewDelegate: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
}

final class AccountView: UIView {
    
    weak var delegate: AccountViewDelegate?
    
    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let collection = UICollectionView(frame: .init(), collectionViewLayout: layout)
        collection.showsHorizontalScrollIndicator = false
        collection.showsVerticalScrollIndicator = false
        return collection
    }()
    
    lazy var entranceView: EntranceView = {
        var view = EntranceView()
        return view
    }()
    
//    lazy var headerView: HeaderView = {
//        var view = HeaderView()
//        view.titleLabel.text = "Аккаунт"
//        view.leftButton.removeFromSuperview()
//        view.rightButton.removeFromSuperview()
//        view.backgroundColor = .systemBlue
//        return view
//    }()
    
    private lazy var headerView = HeaderView()
    

    required init(delegate: AccountViewDelegate, headerModel: HeaderViewModel) {
        super.init(frame: .zero)
        self.delegate = delegate
        setupCollectionView()
        addSubviews()
        makeConstraints()
        setupElement(headerModel: headerModel)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupElement(headerModel: HeaderViewModel) {
        entranceView.isHidden = true
        collectionView.isHidden = true
        headerView.configure(model: headerModel)
    }
    
    private func addSubviews() {
        addSubview(entranceView)
        addSubview(collectionView)
        addSubview(headerView)

    }
    
    private func setupCollectionView(){
        collectionView.dataSource = delegate
        collectionView.delegate = delegate
        collectionView.register(UserCell.self, forCellWithReuseIdentifier: UserCell.identifire)
        collectionView.register(UserInfoCell.self, forCellWithReuseIdentifier: UserInfoCell.identifire)
        collectionView.register(UserFriendsCell.self, forCellWithReuseIdentifier: UserFriendsCell.identifire)
        collectionView.register(UserFriendCell.self, forCellWithReuseIdentifier: UserFriendCell.identifire)
        
        (collectionView.collectionViewLayout as! UICollectionViewFlowLayout).estimatedItemSize = UICollectionViewFlowLayout.automaticSize
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        collectionView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom)//.offset(20)
            $0.left.equalTo(safeAreaLayoutGuide)//.offset(20)
            $0.bottom.equalTo(self) //.offset(-20)
            $0.right.equalTo(safeAreaLayoutGuide)//.offset(-20)
        }
        
        entranceView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-30)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
            $0.height.equalTo(300)
        }
    }
}

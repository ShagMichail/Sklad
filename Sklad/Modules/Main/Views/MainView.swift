//
//  MainView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//

import UIKit

protocol MainViewDelegate: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
//    func didTapRightButton()
}

class MainView: UIView {
    
    weak var delegate: MainViewDelegate?
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let collection = UICollectionView(frame: .init(), collectionViewLayout: layout)
        collection.showsHorizontalScrollIndicator = false
        collection.showsVerticalScrollIndicator = false
        return collection
    }()
    
    private lazy var headerView = HeaderView()
    
//    private lazy var headerView: HeaderView = {
//        var view = HeaderView()
//        view.titleLabel.text = "Вакансии"
//        view.leftButton.removeFromSuperview()
//        view.rightButton.removeFromSuperview()
//        view.backgroundColor = .systemBlue
//        return view
//    }()
    
    init(delegate: MainViewDelegate, headerModel: HeaderViewModel) {
        super.init(frame: .zero)
        self.delegate = delegate
        addSubviews()
        setupView()
        setupElement(headerModel: headerModel)
        setupCollectionView()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews(){
        addSubview(collectionView)
        addSubview(headerView)
    }
    
    private func setupView(){
        backgroundColor = .white
    }
    
    private func setupElement(headerModel: HeaderViewModel) {
//        headerView.rightButton.addTarget(self, action: #selector(didTapRightButton), for: .touchUpInside)
        headerView.configure(model: headerModel)
//        headerView.leftButton.removeFromSuperview()
//        headerView.rightButton.removeFromSuperview()
    }
    
    private func setupCollectionView(){
        collectionView.dataSource = delegate
        collectionView.delegate = delegate
        collectionView.register(VacancyCell.self, forCellWithReuseIdentifier: VacancyCell.identifire)
    }
    
    private func setupLayout(){
        
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        collectionView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom)//.offset(20)
            $0.left.equalTo(safeAreaLayoutGuide) //.offset(20)
            $0.bottom.equalTo(self) //.offset(-20)
            $0.right.equalTo(safeAreaLayoutGuide) //.offset(-20)
        }
    }
        
//    @objc func didTapRightButton() {
//        delegate?.didTapRightButton()
//    }
}

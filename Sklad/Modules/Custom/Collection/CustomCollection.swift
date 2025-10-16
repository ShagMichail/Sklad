////
////  CustomCollection.swift
////  Sklad
////
////  Created by Михаил Шаговитов on 15.11.2024.
////
//
//import UIKit
//import SnapKit
//
//class CustomCollectionVC: UIViewController {
//    private lazy var collectionView: UICollectionView = {
//        let layout = UICollectionViewFlowLayout()
//        let collection = UICollectionView(frame: .init(), collectionViewLayout: layout)
//        collection.showsHorizontalScrollIndicator = false
//        collection.showsVerticalScrollIndicator = false
//        return collection
//    }()
//    
//    let cell: UICollectionViewCell
//    
//    init(cell: UICollectionViewCell) {
//        self.cell = cell
//        super.init(nibName: nil, bundle: nil)
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        setupAdd()
//        setupLayout()
//        setupCollectionView()
//
//    }
//    
//    private func setupAdd(){
//        view.addSubview(collectionView)
//    }
//    
//    private func setupCollectionView(){
//        collectionView.delegate = self
//        collectionView.dataSource = self
//        collectionView.register(HumanCell.self, forCellWithReuseIdentifier: HumanCell.identifire)
//    }
//    
//    private func setupLayout(){
//        
//        collectionView.snp.makeConstraints {
//            $0.top.equalTo(view).offset(20)
//            $0.left.equalTo(view).offset(20)
//            $0.bottom.equalTo(view).offset(-20)
//            $0.right.equalTo(view).offset(-20)
//        }
//    }
//}
//
//// MARK: - UICollectionViewDataSource
//extension CustomCollectionVC: UICollectionViewDataSource,UICollectionViewDelegate {
//    
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//    
//        return 3
//    }
//
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HumanCell.identifire, for: indexPath) as? HumanCell else { return UICollectionViewCell() }
//            
//        //            let human = datasource[indexPath.row]
//        cell.configure(with: "Тут")
//        
//        return cell
//    }
//}

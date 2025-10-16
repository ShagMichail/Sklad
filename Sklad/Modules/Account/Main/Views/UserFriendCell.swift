//
//  UserFriendCell.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 24.02.2025.
//

import UIKit
import SnapKit

protocol UserFriendCellProtocol: AnyObject {
    func didTapEditButton()
}

final class UserFriendCell: UICollectionViewCell {
    
    weak var delegate: UserFriendCellProtocol?
            
    lazy var tgLabel = CutomFormLabels()
    lazy var professionfLabel = CutomFormLabels()
    lazy var circleLabel = CutomFormLabels()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupElement()
        addSubviews()
        makeConstraints()
    }
    required init?(coder: NSCoder) {
        super .init(coder: coder)
        fatalError("init(coder:) has not been implemented")
    }
    
    override func systemLayoutSizeFitting(
        _ targetSize: CGSize,
        withHorizontalFittingPriority horizontalFittingPriority: UILayoutPriority,
        verticalFittingPriority: UILayoutPriority) -> CGSize {
            
        var targetSize = targetSize
        targetSize.height = CGFloat.greatestFiniteMagnitude
        
        let size = super.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        return size
    }
    
    private func setupElement() {
        backgroundColor = .white
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0.0, height: 10.0)
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 10
        layer.cornerRadius = 20
    }
    
    func configure(user: UserFriendModel) {
        tgLabel.configure(title: "Телеграмм друга:", info: user.tg)
        professionfLabel.configure(title: "Профессия друга:", info: user.profession)
        circleLabel.configure(title: "Круг общения:", info: user.circle)
    }
    
    private func addSubviews() {
        addSubview(tgLabel)
        addSubview(professionfLabel)
        addSubview(circleLabel)
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        tgLabel.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide).inset(20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        professionfLabel.snp.makeConstraints {
            $0.top.equalTo(tgLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        circleLabel.snp.makeConstraints {
            $0.top.equalTo(professionfLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
        }
    }
    
    @objc
    func didTapEditButton() {
        delegate?.didTapEditButton()
    }
}


extension UserFriendCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}



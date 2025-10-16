//
//  FriendMessage.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 27.02.2025.
//

import UIKit
import SnapKit

protocol FriendMessageCellProtocol: AnyObject {
    func didTapAddButton()
}

final class FriendMessageCell: UICollectionViewCell {
    
    weak var delegate: FriendMessageCellProtocol?
    
    lazy var addButton: UIButton = {
        var button = UIButton(type: .system)
        button.backgroundColor = UIColor.systemRed
        button.layer.cornerRadius = 20
        button.setTitle("Добавить друзей", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.addTarget(self, action: #selector(didTapAddButton), for: .touchUpInside)
        return button
    }()
        
    lazy var friendsLabel: UILabel = {
        var label = UILabel()
        label.textColor = .black
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()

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
        layer.borderColor = UIColor.black.cgColor
        layer.borderWidth = 2.0
        layer.cornerRadius = 20
    }
    
    func configure(info: String) {
        friendsLabel.text = info
    }
    
    private func addSubviews() {
        addSubview(friendsLabel)
        addSubview(addButton)
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        friendsLabel.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide).inset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        addButton.snp.makeConstraints {
            $0.top.equalTo(friendsLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide).inset(15)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
        }
    }
    
    @objc
    func didTapAddButton() {
        delegate?.didTapAddButton()
    }
}


extension FriendMessageCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}


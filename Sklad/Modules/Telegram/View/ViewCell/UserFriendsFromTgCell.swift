//
//  UserFriendsFromTgCell.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 26.02.2025.
//

import UIKit

protocol UserFriendsFromTgCellProtocol: AnyObject {
    func didTapDeleteFriendButton(_ sender: UIButton)
    func didTapAddFriendButton(telegram: String, profession: String, circle: String, _ sender: UIButton)
}

final class UserFriendsFromTgCell: UICollectionViewCell {
    
    weak var delegate: UserFriendsFromTgCellProtocol?
            
    lazy var tgLabel = CutomFormLabels()
    lazy var professionfLabel = CutomFormFriendsField()
    lazy var circleLabel = CutomFormFriendsField()
    
    lazy var deleteButton: UIButton = {
        var button = UIButton(type: .system)
        button.backgroundColor = UIColor.systemRed
        button.layer.cornerRadius = 20
        button.setTitle("Удалить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.addTarget(self, action: #selector(didTapDeleteButton), for: .touchUpInside)
        return button
    }()
    
    lazy var addButton: UIButton = {
        var button = UIButton(type: .system)
        button.backgroundColor = UIColor.systemBlue
        button.layer.cornerRadius = 20
        button.setTitle("Добавить друга", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.addTarget(self, action: #selector(didTapAddButton), for: .touchUpInside)
        return button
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
    
    func configure(user: UserFriend, tag: Int) {
        tgLabel.configure(title: "Телеграмм друга:", info: "@\(user.tg)")
        professionfLabel.configure(title: "Профессия друга:", info: user.profession)
        circleLabel.configure(title: "Круг общения:", info: user.circle)
        if user.add {
            addButton.isUserInteractionEnabled = false
            addButton.backgroundColor = UIColor.gray
        } else {
            addButton.isUserInteractionEnabled = true
            addButton.backgroundColor = UIColor.systemBlue
        }
        deleteButton.tag = tag
        addButton.tag = tag
    }
    
    private func addSubviews() {
        addSubview(tgLabel)
        addSubview(professionfLabel)
        addSubview(circleLabel)
        addSubview(deleteButton)
        addSubview(addButton)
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
        }
        
        addButton.snp.makeConstraints {
            $0.top.equalTo(circleLabel.snp.bottom).inset(-20)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(15)
            $0.trailing.equalTo(deleteButton.snp.leading).inset(-15)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
            $0.width.equalTo((self.bounds.width / 2) - 55)
        }
        
        deleteButton.snp.makeConstraints {
            $0.top.equalTo(circleLabel.snp.bottom).inset(-20)
            $0.leading.equalTo(addButton.snp.trailing).inset(-15)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(15)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
            $0.width.equalTo((self.bounds.width / 2) - 55)
        }
    }
    
    @objc
    func didTapDeleteButton(_ sender: UIButton) {
        delegate?.didTapDeleteFriendButton(sender)
    }
    
    @objc
    func didTapAddButton(_ sender: UIButton) {
        guard let telegram = tgLabel.infoLabel.text,
              let profession = professionfLabel.infoTextField.text,
              let circle = circleLabel.infoTextField.text
        else { return }
        delegate?.didTapAddFriendButton(telegram: telegram, profession: profession, circle: circle, sender)
    }
}


extension UserFriendsFromTgCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}


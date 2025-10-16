//
//  UserView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol UserCellProtocol: AnyObject {
    func didTapExitButton()
}

final class UserCell: UICollectionViewCell {
    
    weak var delegate: UserCellProtocol?
    
    lazy var userImage: UIImageView = {
        var image = UIImageView()
        image.image = UIImage(systemName: "person.text.rectangle")
       
        return image
    }()
    
    lazy var exitButton: UIButton = {
        var button = UIButton(type: .system)
        button.backgroundColor = UIColor.systemRed
        button.layer.cornerRadius = 20
        button.setTitle("Выйти", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.addTarget(self, action: #selector(didTapExitButton), for: .touchUpInside)
        return button
    }()
        
    lazy var userNameLabel: UILabel = {
        var label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .left
        return label
    }()
    
    lazy var userLastNameLabel: UILabel = {
        var label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .left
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
    
    private func setupElement() {
        backgroundColor = .white
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0.0, height: 10.0)
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 10
        layer.cornerRadius = 20
    }
    
    func configure(user: UserModel) {
        userImage.image = UIImage(systemName: "person.fill.checkmark")
        userNameLabel.text = user.firstName
        userLastNameLabel.text = user.lastName
    }
    
    private func addSubviews() {
        addSubview(userImage)
        addSubview(userNameLabel)
        addSubview(userLastNameLabel)
        addSubview(exitButton)
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        exitButton.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide).inset(15)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(15)
            $0.width.equalTo(120)
            $0.height.equalTo(40)
        }
        
        userImage.snp.makeConstraints {
            $0.top.equalTo(exitButton.snp.bottom).inset(-15)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(15)
            $0.height.equalTo(60)
            $0.width.equalTo(80)
        }
        
        userNameLabel.snp.makeConstraints {
            $0.top.equalTo(exitButton.snp.bottom).inset(-15)
            $0.leading.equalTo(userImage.snp.trailing).inset(-10)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(15)

        }
        
        userLastNameLabel.snp.makeConstraints {
            $0.top.equalTo(userNameLabel.snp.bottom).inset(-15)
            $0.leading.equalTo(userImage.snp.trailing).inset(-10)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(15)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(15)

        }
    }
    
    @objc
    func didTapExitButton() {
        delegate?.didTapExitButton()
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
}


extension UserCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}

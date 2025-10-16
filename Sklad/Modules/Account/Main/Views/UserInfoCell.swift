//
//  UserInfoCell.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol UserInfoCellProtocol: AnyObject {
    func didTapEditButton()
}

final class UserInfoCell: UICollectionViewCell {
    
    weak var delegate: UserInfoCellProtocol?
    
    lazy var editButton: UIButton = {
        var button = UIButton(type: .system)
        button.backgroundColor = UIColor.systemRed
        button.layer.cornerRadius = 20
        button.setTitle("Редактировать", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.addTarget(self, action: #selector(didTapEditButton), for: .touchUpInside)
        return button
    }()
        
    lazy var emailLabel = CutomFormLabels()
    lazy var phoneLabel = CutomFormLabels()
    lazy var professionfLabel = CutomFormLabels()
    lazy var descriptionfLabel = CutomFormLabels()
    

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
    
    func configure(user: UserInfoModel) {
//        var profession = ""
        emailLabel.configure(title: "Ваша почта:", info: user.email)
        phoneLabel.configure(title: "Ваша телефон:", info: user.phoneNumber)
//        profession = user.professionInfo.isEmpty ? "Расскажите нам, а мы передадим HR" : user.professionInfo
        professionfLabel.configure(title: "Ваша профессия:", info: user.professionInfo.isEmpty ? "Расскажите нам, а мы передадим HR" : user.professionInfo)
//        description = user.descriptionInfo.isEmpty ? "Расскажите нам, а мы передадим HR" : user.descriptionInfo
        descriptionfLabel.configure(title: "Ваша лучшие проекты:", info: user.descriptionInfo.isEmpty ? "Расскажите нам, а мы передадим HR" : user.descriptionInfo)
    }
    
    private func addSubviews() {
        addSubview(emailLabel)
        addSubview(phoneLabel)
        addSubview(professionfLabel)
        addSubview(descriptionfLabel)
        addSubview(editButton)
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        emailLabel.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide).inset(20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        phoneLabel.snp.makeConstraints {
            $0.top.equalTo(emailLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        professionfLabel.snp.makeConstraints {
            $0.top.equalTo(phoneLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        descriptionfLabel.snp.makeConstraints {
            $0.top.equalTo(professionfLabel.snp.bottom).inset(-20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide)//.inset(15)
        }
        
        editButton.snp.makeConstraints {
            $0.top.equalTo(descriptionfLabel.snp.bottom).inset(-20)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.trailing.leading.equalTo(safeAreaLayoutGuide).inset(15)
            $0.height.equalTo(40)
        }
    }
    
    @objc
    func didTapEditButton() {
        delegate?.didTapEditButton()
    }
}


extension UserInfoCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}


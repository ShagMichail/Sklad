//
//  CutomFormFriends.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 27.02.2025.
//

import UIKit
import SnapKit

class CutomFormFriendsField: UIView {
    
    lazy var titleLabel: UILabel = {
        var label = UILabel()
        label.textColor = .gray
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    lazy var infoTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите требуемые данные"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        tf.text = "Ios-Разработчик"
        return tf
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(title: String, info: String) {
        titleLabel.text = title
        infoTextField.text = info
    }
    
    private func addSubviews() {
        addSubview(titleLabel)
        addSubview(infoTextField)
    }
    
    private func makeConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide)//.inset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        infoTextField.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).inset(-10)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.bottom.equalTo(safeAreaLayoutGuide)//.inset(20)
        }
    }
}



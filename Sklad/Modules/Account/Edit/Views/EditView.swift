//
//  EditView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol EditViewDelegat: AnyObject {
    func didTapBackButton()
    func editButtonTapped(profession: String,
                          description: String)
}

final class EditView: UIView {
    
    lazy var headerView: HeaderView = {
        var view = HeaderView()
        view.titleLabel.text = "Редактировать"
        view.rightButton.removeFromSuperview()
        view.backgroundColor = .systemBlue
        return view
    }()
    
    lazy var professionTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Ваша профессия"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        return tf
    }()
    
    lazy var descriptionTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Расскажите про ваши самые большие достижения"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        return tf
    }()
    
    
    lazy var editButton: UIButton = {
        var button = UIButton(type: .system)
        
        button.setTitle("Редактировать", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0.0, height: 10.0)
        button.layer.shadowOpacity = 0.3
        button.layer.shadowRadius = 10
        button.layer.cornerRadius = 20
        button.addTarget(self, action: #selector(editButtonTapped), for: .touchUpInside)
        return button
    }()
    
    weak var delegate: EditViewDelegat?
    weak var textFieldDelegat: TextFieldDelegate?
    
    required init(delegate: EditViewDelegat) {
        super.init(frame: .zero)
        self.delegate = delegate
        self.backgroundColor = .white
        addSubviews()
        setupDelegate()
        setupElements()
        
    }
    required init?(coder: NSCoder) {
        super .init(coder: coder)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        makeConstraints()
    }
    
    func setupDelegate(){
//        cityTextField.delegate = textFieldDelegat
//        fullnameTextField.delegate = textFieldDelegat
//        numberTextField.delegate = textFieldDelegat
    }
    
    func setupElements(){
        
        headerView.leftButton.addTarget(self, action: #selector(didTapBackButton), for: .touchUpInside)
        
        backgroundColor = UIColor.white

    }
    
    private func addSubviews() {
        addSubview(headerView)
        addSubview(professionTextField)
        addSubview(descriptionTextField)
        addSubview(editButton)
    }
    
    func configure(user: UserInfoModel) {
        professionTextField.text = user.professionInfo
        descriptionTextField.text = user.descriptionInfo
    }
    
    private func makeConstraints() {
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        professionTextField.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        descriptionTextField.snp.makeConstraints {
            $0.top.equalTo(professionTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        editButton.snp.makeConstraints {
            $0.top.equalTo(descriptionTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
            $0.height.equalTo(50)
        }
    }
    
    @objc
    func editButtonTapped() {
        guard let profession = professionTextField.text,
              let description = descriptionTextField.text
        else { return }
        delegate?.editButtonTapped(profession: profession, description: description)
    }
    
    @objc
    func didTapBackButton() {
        delegate?.didTapBackButton()
    }
}


//
//  RegistrationView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol GoToRegistration: AnyObject {
//    func didTapBackButton()
    func registrationButtonTapped(firstName: String,
                                  lastName: String,
                                  number: String,
                                  email: String,
                                  password: String)
    func loginButtonTapped()
}

final class RegistrationView: UIView {
    
//    lazy var headerView: HeaderView = {
//        var view = HeaderView()
//        view.titleLabel.text = "Вход в аккаунт"
//        view.rightButton.removeFromSuperview()
//        view.backgroundColor = .systemBlue
//        return view
//    }()
    
    private lazy var headerView = HeaderView()
    
    lazy var singUpLabel: UILabel = {
        let label = UILabel()
        
        return label
    }()
    
    lazy var firstNameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваше имя"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        tf.text = "Михаил"
        return tf
    }()
    
    lazy var lastNameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите вашу фамилию"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        tf.text = "Шаговитов"
        return tf
    }()
    
    lazy var numberTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваш телефон"
        tf.returnKeyType = .done
        tf.textContentType = .telephoneNumber
        tf.keyboardType = .numberPad
        tf.keyboardAppearance = .light
        tf.borderStyle = .roundedRect
        tf.text = "+79999999999"
        return tf
    }()
    
    lazy var emailTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваше email"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.keyboardType = .emailAddress
        tf.textContentType = .emailAddress
        tf.keyboardAppearance = .light
        tf.text = "Shiga2001@mail.ru"
        return tf
    }()
    
    lazy var passwordTextFiel: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваше пароль"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .password
        tf.isSecureTextEntry = true
        tf.keyboardAppearance = .light
        tf.text = "123456"
        return tf
    }()
    
    lazy var signUpButton: UIButton = {
        var button = UIButton(type: .system)
        
        button.setTitle("Зарегистрироваться", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0.0, height: 10.0)
        button.layer.shadowOpacity = 0.3
        button.layer.shadowRadius = 10
        button.layer.cornerRadius = 20
        button.addTarget(self, action: #selector(registrationButtonTapped), for: .touchUpInside)
        return button
    }()
    
    lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        
        let atts: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.systemBlue, .font: UIFont.boldSystemFont(ofSize: 16)]
        
        let attriburedTitle = NSMutableAttributedString(string: "Войти",
                                                        attributes: atts)
        
        button.setAttributedTitle(attriburedTitle, for: .normal)
        
        button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    weak var delegate: GoToRegistration?
    weak var textFieldDelegat: TextFieldDelegate?
    
    required init(delegate: GoToRegistration, textFieldDelegat: TextFieldDelegate, headerModel: HeaderViewModel) {
        super.init(frame: .zero)
        self.delegate = delegate
        self.textFieldDelegat = textFieldDelegat
        self.backgroundColor = .white
        addSubviews()
        setupDelegate()
        setupElements(headerModel: headerModel)
        
    }
    required init?(coder: NSCoder) {
        super .init(coder: coder)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        makeConstraints()
    }
    
    func setupDelegate(){
        firstNameTextField.delegate = textFieldDelegat
        lastNameTextField.delegate = textFieldDelegat
        passwordTextFiel.delegate = textFieldDelegat
        numberTextField.delegate = textFieldDelegat
        emailTextField.delegate = textFieldDelegat
    }
    
    func setupElements(headerModel: HeaderViewModel){
        headerView.configure(model: headerModel)
        
//        headerView.leftButton.addTarget(self, action: #selector(didTapBackButton), for: .touchUpInside)
        
        backgroundColor = UIColor.white
        
        let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
        let underlineAttributedString = NSAttributedString(string: "StringWithUnderLine", attributes: underlineAttribute)
        singUpLabel.font = UIFont.boldSystemFont(ofSize: 16)
        singUpLabel.textColor = UIColor.systemBlue
        singUpLabel.attributedText = underlineAttributedString
        singUpLabel.text = "Регистрация"
    }
    
    private func addSubviews() {
        addSubview(headerView)
        addSubview(singUpLabel)
        addSubview(loginButton)
        addSubview(emailTextField)
        addSubview(passwordTextFiel)
        addSubview(firstNameTextField)
        addSubview(numberTextField)
        addSubview(lastNameTextField)
        addSubview(signUpButton)
    }
    
    private func makeConstraints() {
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        loginButton.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-20)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        singUpLabel.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-20)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        firstNameTextField.snp.makeConstraints {
            $0.top.equalTo(singUpLabel.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        lastNameTextField.snp.makeConstraints {
            $0.top.equalTo(firstNameTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        numberTextField.snp.makeConstraints {
            $0.top.equalTo(lastNameTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        emailTextField.snp.makeConstraints {
            $0.top.equalTo(numberTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        passwordTextFiel.snp.makeConstraints {
            $0.top.equalTo(emailTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        signUpButton.snp.makeConstraints {
            $0.top.equalTo(passwordTextFiel.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
            $0.height.equalTo(50)
        }
    }
    
    @objc
    func registrationButtonTapped() {
        guard let firstName = firstNameTextField.text,
              let lastName = lastNameTextField.text,
              let number = numberTextField.text,
              let email = emailTextField.text,
              let password = passwordTextFiel.text
        else { return }
        
        delegate?.registrationButtonTapped(firstName: firstName,
                                           lastName: lastName,
                                           number: number,
                                           email: email,
                                           password: password)
        
    }
    
//    @objc
//    func didTapBackButton() {
//        delegate?.didTapBackButton()
//    }
    
    @objc
    func loginButtonTapped() {
        delegate?.loginButtonTapped()
    }
    
}

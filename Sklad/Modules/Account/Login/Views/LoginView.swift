//
//  LoginVC.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit
import SnapKit

protocol GoToLogin: AnyObject {
//    func didTapBackButton()
    func loginButtonTapped(email: String, password: String)
    func registrirtButtonTapped()
    func resetButtonTapped()
}


final class LoginView: UIView {
    
//    lazy var headerView: HeaderView = {
//        var view = HeaderView()
//        view.titleLabel.text = "Вход в аккаунт"
//        view.rightButton.removeFromSuperview()
//        view.backgroundColor = .systemBlue
//        return view
//    }()
    
    private lazy var headerView = HeaderView()
    
    lazy var logInLabel: UILabel = {
        let label = UILabel()
        
        return label
    }()
    
    lazy var emailTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваш Email"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.keyboardType = .emailAddress
        tf.textContentType = .emailAddress
        tf.keyboardAppearance = .light
        return tf
    }()
    
    lazy var passwordTextFiel: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваш пароль"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .password
        tf.keyboardAppearance = .light
        tf.isSecureTextEntry = true
        return tf
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("Отправить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .red
        button.layer.cornerRadius = 8
        button.tintColor = .white
        return button
    }()
    
    lazy var forgotPasswordButton: UIButton = {
        let button = UIButton(type: .system)
        
        let atts: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.systemBlue, .font: UIFont.systemFont(ofSize: 15)]
        
        let attriburedTitle = NSMutableAttributedString(string: "Забыли свой пароль? ",
                                                        attributes: atts)
        let boldAtts: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.systemBlue, .font: UIFont.boldSystemFont(ofSize: 15)]
        attriburedTitle.append(NSAttributedString(string: "Поменяйте.", attributes: boldAtts))
        
        button.setAttributedTitle(attriburedTitle, for: .normal)
        
        button.addTarget(self, action: #selector(resetButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
//    lazy var dividerView = DividerView()
    
    lazy var signUpButton: UIButton = {
        let button = UIButton(type: .system)
        
        let atts: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.systemBlue, .font: UIFont.boldSystemFont(ofSize: 16)]
        
        let attriburedTitle = NSMutableAttributedString(string: "Регистрация",
                                                        attributes: atts)
        
        button.setAttributedTitle(attriburedTitle, for: .normal)
        
        button.addTarget(self, action: #selector(registrirtButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    
    weak var delegate: GoToLogin?
    weak var textFieldDelegat: TextFieldDelegate?
    
    required init(delegate: GoToLogin, textFieldDelegat: TextFieldDelegate, headerModel: HeaderViewModel) {
        super.init(frame: .zero)
        self.delegate = delegate
        self.textFieldDelegat = textFieldDelegat
        self.backgroundColor = .white

        addSubviews()
        setupDelegate()
        setupShadowButton()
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
        passwordTextFiel.delegate = textFieldDelegat
        emailTextField.delegate = textFieldDelegat
    }
    
    func setupElements(headerModel: HeaderViewModel){
        headerView.configure(model: headerModel)
//        headerView.leftButton.addTarget(self, action: #selector(didTapBackButton), for: .touchUpInside)

        backgroundColor = UIColor.white

        let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
        let underlineAttributedString = NSAttributedString(string: "StringWithUnderLine", attributes: underlineAttribute)
        logInLabel.font = UIFont.boldSystemFont(ofSize: 16)
        logInLabel.textColor = UIColor.systemBlue
        logInLabel.attributedText = underlineAttributedString
        logInLabel.text = "Войти"
        
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        loginButton.addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        loginButton.addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside])
    }
    
    private func addSubviews() {
        addSubview(headerView)
        addSubview(logInLabel)
        addSubview(signUpButton)
        addSubview(emailTextField)
        addSubview(passwordTextFiel)
        addSubview(loginButton)
        addSubview(forgotPasswordButton)
//        addSubview(dividerView)
    }
    
    private func makeConstraints() {
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        logInLabel.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-20)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        signUpButton.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).inset(-20)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        emailTextField.snp.makeConstraints {
            $0.top.equalTo(signUpButton.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        passwordTextFiel.snp.makeConstraints {
            $0.top.equalTo(emailTextField.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
        }
        
        loginButton.snp.makeConstraints {
            $0.top.equalTo(passwordTextFiel.snp.bottom).inset(-20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
            $0.height.equalTo(50)
        }
        
//        dividerView.snp.makeConstraints {
//            $0.top.equalTo(loginButton.snp.bottom).inset(-30)
//            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
//        }
////        
//        forgotPasswordButton.snp.makeConstraints {
//            $0.top.equalTo(dividerView.snp.bottom).inset(-20)
//            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(30)
//        }
        
    }
    
    private func setupShadowButton() {
        loginButton.layer.shadowColor = UIColor.black.cgColor
        loginButton.layer.shadowOpacity = 0.5
        loginButton.layer.shadowOffset = CGSize(width: 0, height: 5)
        loginButton.layer.shadowRadius = 5
    }
    
    @objc
    func loginButtonTapped() {
        var flag = false
        guard let textEmail = emailTextField.text,
              let textPassword = passwordTextFiel.text
        else { return }
        
        if textEmail.isEmpty {
            emailTextField.backgroundColor = .red
            flag = true
        }
        if textPassword.isEmpty {
            passwordTextFiel.backgroundColor = .red
            flag = true
        }
        
        if !flag {
            delegate?.loginButtonTapped(email: textEmail, password: textPassword)
        }
    }
    
//    @objc
//    func didTapBackButton() {
//        delegate?.didTapBackButton()
//    }
    
    @objc
    func registrirtButtonTapped() {
        delegate?.registrirtButtonTapped()
    }
    
    @objc
    func resetButtonTapped() {
        delegate?.resetButtonTapped()
    }
    
    @objc
    func buttonPressed() {
        // Анимация уменьшения масштаба при нажатии
        UIView.animate(withDuration: 0.1, animations: {
            self.loginButton.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            self.loginButton.layer.shadowOpacity = 0
        })
    }
    
    @objc
    func buttonReleased() {
        // Анимация возврата к исходному масштабу при отпускании
        UIView.animate(withDuration: 0.1, animations: {
            self.loginButton.transform = CGAffineTransform.identity
            self.setupShadowButton()
        })
    }
}

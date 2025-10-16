//
//  LoginVC.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import UIKit

protocol TextFieldDelegate: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool
    func textFieldDidBeginEditing(_ textField: UITextField)
    func textFieldDidEndEditing(_ textField: UITextField)
}

final class LoginVC: UIViewController {
    
    let viewModel: AccountViewModel
    
    
    lazy var contentLoginView = LoginView(delegate: self, textFieldDelegat: self, headerModel: HeaderViewModel(text: "Вход в аккаунт", font: .systemFont(ofSize: 30), background: nil, delegate: self, removeLeftButton: false, removeRightButton: true))
    lazy var contentRegistrationView = RegistrationView(delegate: self, textFieldDelegat: self, headerModel: HeaderViewModel(text: "Вход в аккаунт", font: .systemFont(ofSize: 30), background: nil, delegate: self, removeLeftButton: false, removeRightButton: true))
    
    //для форматирования строки телефона
    private let maxNumberCount = 11
    private let regex = try! NSRegularExpression(pattern: "[\\+\\s-\\(\\)]", options: .caseInsensitive)
    
    
    init(viewModel: AccountViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavBar()
        setupTabBar()
    }
    
    private func setupNavBar() {
        navigationController?.navigationBar.isHidden = true
    }
    
    private func setupTabBar() {
        self.tabBarController?.tabBar.isHidden = true
    }

    override func loadView() {
        view = contentLoginView
    }
    
    //для форматирования строки телефона
    private func format(phoneNumber: String, shouldRemoveLastDigit: Bool) -> String {
        guard !(shouldRemoveLastDigit && phoneNumber.count <= 2) else { return "" }
        
        let range = NSString(string: phoneNumber).range(of: phoneNumber)
        var number = regex.stringByReplacingMatches(in: phoneNumber, options: [], range: range, withTemplate: "")
        
        if number.count > maxNumberCount {
            let maxIndex = number.index(number.startIndex, offsetBy: maxNumberCount)
            number = String(number[number.startIndex..<maxIndex])
        }
        
        if shouldRemoveLastDigit {
            let maxIndex = number.index(number.startIndex, offsetBy: number.count - 1)
            number = String(number[number.startIndex..<maxIndex])
        }
        
        let maxIndex = number.index(number.startIndex, offsetBy: number.count)
        let regRange = number.startIndex..<maxIndex
        
        if number.count < 7 {
            let pattern = "(\\d)(\\d{3})(\\d+)"
            number = number.replacingOccurrences(of: pattern, with: "$1 ($2) $3", options: .regularExpression, range: regRange)
        } else {
            let pattern = "(\\d)(\\d{3})(\\d{3})(\\d{2})(\\d+)"
            number = number.replacingOccurrences(of: pattern, with: "$1 ($2) $3-$4-$5", options: .regularExpression, range: regRange)
        }
        
        if number.count == 1 {
            return "+" + "7"
        } else {
            return "+" + number
        }
    }
    
    public func sendVerificationMail() {

    }
}

extension LoginVC: GoToLogin {
    func didTapBackButton() {
        navigationController?.popViewController(animated: true)
    }
    
    func loginButtonTapped(email: String, password: String) {
        
        
        viewModel.login(login: email, password: password) { success, errorMessage in
            if success {
                let controller = self.navigationController?.parent
                if controller?.superclass?.description() == Optional<String>.some("UITabBarController") {
                    self.navigationController?.popToRootViewController(animated: false)
                }
            } else {
                let alert = UIAlertController(title: "Ошибка", message: errorMessage, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "ОК", style: .cancel))
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    func registrirtButtonTapped() {
        view = contentRegistrationView
    }
    
    func resetButtonTapped() {
//        let controller = ResetPasswordVC()
//        navigationController?.pushViewController(controller, animated: true)
    }
}

extension LoginVC: GoToRegistration {
    func registrationButtonTapped(firstName: String,
                                  lastName: String,
                                  number: String,
                                  email: String,
                                  password: String) {
        let filteredPhoneNumber = number.filter { $0.isNumber || $0 == "+" }
        viewModel.register(firstName: firstName, lastName: lastName, number: filteredPhoneNumber, email: email, password: password) { success, errorMessage in
            if success {
                print("Вход выполнен успешно!")
                let controller = self.navigationController?.parent
                if controller?.superclass?.description() == Optional<String>.some("UITabBarController") {
                    self.navigationController?.popToRootViewController(animated: false)
                }
            } else {
                let alert = UIAlertController(title: "Ошибка", message: errorMessage, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "ОК", style: .cancel))
                self.present(alert, animated: true, completion: nil)
            }
            
        }
    }
    
    
    func loginButtonTapped() {
        view = contentLoginView
    }
}

extension LoginVC: TextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        // Изменяем цвет фона на желтый при начале редактирования
        textField.backgroundColor = .white
    }
    
    // Метод делегата, который вызывается, когда редактирование заканчивается
    func textFieldDidEndEditing(_ textField: UITextField) {
        guard let text = textField.text else { return }
        
        if text.isEmpty {
            // Если текстовое поле пустое, выделяем его красным
            textField.backgroundColor = .red

        }
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == contentRegistrationView.numberTextField {
            let fullString = (textField.text ?? "") + string
            textField.text = format(phoneNumber: fullString, shouldRemoveLastDigit: range.length == 1)
            return false
        } else {
            return true
        }
    }
}

extension LoginVC: HeaderViewDelegate {
    func didTapRightButton() {
        print()
    }
    
    func didTapLeftButton() {
        navigationController?.popViewController(animated: true)
    }
}

//
//  FormView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//

import UIKit

protocol FormViewDelegate: AnyObject {
    func submitData(telegram: String)
}

class FormView: UIView {
    
    private weak var delegate: FormViewDelegate?
    
    private lazy var textField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите ваш НИК"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private lazy var displayLabel: UILabel = {
        let label = UILabel()
        label.text = "Введите ваш НИК в Telegram в формате @username"
        label.numberOfLines = 2
        return label
    }()
  
    private lazy var submitButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("Отправить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .red
        button.layer.cornerRadius = 8
        button.tintColor = .white
        return button
    }()
    
    
    init(delegate: FormViewDelegate?) {
        super.init(frame: .zero)
        self.delegate = delegate
        addSubviews()
        setupView()
        setupElement()
        setupShadowButton()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews(){
        addSubview(textField)
        addSubview(displayLabel)
        addSubview(submitButton)
    }
    
    private func setupView(){
        backgroundColor = .white
    }
    
    private func setupShadowButton() {
        submitButton.layer.shadowColor = UIColor.black.cgColor
        submitButton.layer.shadowOpacity = 0.5
        submitButton.layer.shadowOffset = CGSize(width: 0, height: 5)
        submitButton.layer.shadowRadius = 5
    }
    
    private func setupElement() {
        submitButton.addTarget(self, action: #selector(submitData), for: .touchUpInside)
        submitButton.addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        submitButton.addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside])
    }
    
    private func setupLayout(){
        displayLabel.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        textField.snp.makeConstraints {
            $0.top.equalTo(displayLabel.snp.bottom).offset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
        }
        
        submitButton.snp.makeConstraints {
            $0.top.equalTo(textField.snp.bottom).offset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
        }
        
    }
    
    @objc
    func submitData() {
        guard let telegram = textField.text
        else { return }
        // сделать проверку на пустоту значений
        
        delegate?.submitData(telegram: telegram)
    }
    
    
    @objc
    func buttonPressed() {
        // Анимация уменьшения масштаба при нажатии
        UIView.animate(withDuration: 0.1, animations: {
            self.submitButton.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            self.submitButton.layer.shadowOpacity = 0
        })
    }
    
    @objc
    func buttonReleased() {
        // Анимация возврата к исходному масштабу при отпускании
        UIView.animate(withDuration: 0.1, animations: {
            self.submitButton.transform = CGAffineTransform.identity
            self.setupShadowButton()
        })
    }
}

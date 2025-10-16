//
//  TelegramStepView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//

import UIKit

protocol TelegramStepViewDelegate: AnyObject {
    func openTelegram()
}

class TelegramStepView: UIView {
    
    private weak var delegate: TelegramStepViewDelegate?
    
    private lazy var telegramButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("Открыть Telegram", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .red
        button.layer.cornerRadius = 8
        button.tintColor = .white
        return button
    }()
    
    private lazy var displayLabel: UILabel = {
        let label = UILabel()
        label.text = "Перейдите в Telegram и дайте доступ БОТу собрать информацию"
        label.numberOfLines = 2
        return label
    }()
  
    init(delegate: TelegramStepViewDelegate) {
        super.init(frame: .zero)
        self.delegate = delegate

        addSubviews()
        setupView()
        setupElement()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews(){
        addSubview(telegramButton)
        addSubview(displayLabel)
    }
    
    private func setupView(){
        backgroundColor = .white
    }
    
    
    private func setupElement() {
        telegramButton.addTarget(self, action: #selector(openTelegram), for: .touchUpInside)
    }
    
    private func setupLayout(){
        
        displayLabel.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        telegramButton.snp.makeConstraints {
            $0.top.equalTo(displayLabel.snp.bottom).offset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
        }
    }

    @objc func openTelegram() {
        delegate?.openTelegram()
    }
}

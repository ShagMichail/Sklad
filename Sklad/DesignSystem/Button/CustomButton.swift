//
//  CustomButton.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 14.03.2025.
//

import UIKit

protocol CustomButtonDelegate: AnyObject {
    func didTapButton()
}

class CustomButton: UIView {
    
    private weak var delegate: CustomButtonDelegate?
      
    private lazy var customButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.tintColor = .white
        return button
    }()
    
    
    init() {
        super.init(frame: .zero)
        addSubviews()
        setupElement()
        setupShadowButton()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(model: CustomButtonModel?) {
        guard let model = model else { return }
        customButton.backgroundColor = model.background
        customButton.setTitle(model.text, for: .normal)
        delegate = model.delegate
    }
    
    private func addSubviews(){
        addSubview(customButton)
    }

    private func setupShadowButton() {
        customButton.layer.shadowColor = UIColor.black.cgColor
        customButton.layer.shadowOpacity = 0.5
        customButton.layer.shadowOffset = CGSize(width: 0, height: 5)
        customButton.layer.shadowRadius = 5
    }
    
    private func setupElement() {
        customButton.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        customButton.addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        customButton.addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside])
    }
    
    private func setupLayout(){
        customButton.snp.makeConstraints {
            $0.top.bottom.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(40)
        }
    }
    
    @objc
    func didTapButton() {
        delegate?.didTapButton()
    }
    
    @objc
    func buttonPressed() {
        UIView.animate(withDuration: 0.1, animations: {
            self.customButton.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            self.customButton.layer.shadowOpacity = 0
        })
    }
    
    @objc
    func buttonReleased() {
        UIView.animate(withDuration: 0.1, animations: {
            self.customButton.transform = CGAffineTransform.identity
            self.setupShadowButton()
        })
    }
}


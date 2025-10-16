//
//  HeaderView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 14.03.2025.
//

import UIKit

protocol HeaderViewDelegate: AnyObject {
    func didTapRightButton()
    func didTapLeftButton()
}

class HeaderView: UIView {
    
    weak var delegate: HeaderViewDelegate?
    
    lazy var titleLabel: UILabel = {
        var label = UILabel()
        label.textAlignment = .center
        label.textColor = .white
        return label
    }()
    
    lazy var leftButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .white
        button.setImage(UIImage(systemName: "arrowshape.turn.up.left"), for: .normal)
        button.imageView?.isUserInteractionEnabled = false
        button.addTarget(self, action: #selector(didTapLeftButton), for: .touchUpInside)
        return button
    }()
    
    lazy var rightButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .white
        button.setImage(UIImage(systemName: "airplane"), for: .normal)
        button.imageView?.isUserInteractionEnabled = false
        button.addTarget(self, action: #selector(didTapRightButton), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBlue
        addSubviews()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(model: HeaderViewModel) {
        titleLabel.text = model.text
        titleLabel.font = model.font
        delegate = model.delegate
        if let removeLeft = model.removeLeftButton, removeLeft {
            leftButton.removeFromSuperview()
        }
        if let removeRight = model.removeRightButton, removeRight {
            rightButton.removeFromSuperview()
        }
        guard let background = model.background else { return }
        backgroundColor = background
    }
    
    private func addSubviews() {
        addSubview(titleLabel)
        addSubview(leftButton)
        addSubview(rightButton)
    }
    
    private func makeConstraints() {
        leftButton.snp.makeConstraints {
            //$0.centerX.equalTo(self)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(20)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(30)
            $0.width.equalTo(30)
        }
        
        titleLabel.snp.makeConstraints {
            $0.centerX.equalTo(self)
            $0.leading.equalTo(leftButton.snp.trailing) //.inset(-20)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.leading.equalTo(safeAreaLayoutGuide) //.inset(20).priority(.low)
        }
        
        rightButton.snp.makeConstraints {
            //$0.centerX.equalTo(self)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(30)
            $0.width.equalTo(30)
        }
        
    }
    
    @objc func didTapLeftButton() {
        delegate?.didTapLeftButton()
    }
    
    @objc func didTapRightButton() {
        delegate?.didTapRightButton()
    }
}


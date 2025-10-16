//
//  ImageLabelView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 13.03.2025.
//

import UIKit

class ImageLabelView: UIView {
    
    private let containerView: UIView = {
        var view = UIView()
        view.layer.cornerRadius = 6
        return view
    }()
    
    private let imageView = UIImageView()
    
    private let textLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()

    init() {
        super.init(frame: .zero)
        setupCollectionView()
        addSubviews()
        makeConstraints()
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews() {
        addSubview(containerView)
        containerView.addSubview(imageView)
        containerView.addSubview(textLabel)

    }
    
    func configure(model: ImageLabelModel?) {
        guard let model = model else { return }
        textLabel.text = model.text
        textLabel.font = model.font
        imageView.image = model.image
        containerView.backgroundColor = model.background
    }
    
    private func setupCollectionView(){

    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        containerView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        
        imageView.snp.makeConstraints {
            $0.top.equalTo(containerView.snp.top).inset(2)
            $0.leading.equalTo(containerView.snp.leading).inset(5)
            $0.trailing.equalTo(textLabel.snp.leading).inset(-5)
            $0.bottom.equalTo(containerView.snp.bottom).inset(2)
        }
        
        textLabel.snp.makeConstraints {
            $0.top.equalTo(containerView.snp.top).inset(2)
            $0.leading.equalTo(imageView.snp.trailing).inset(-5)
            $0.trailing.equalTo(containerView.snp.trailing).inset(5)
            $0.bottom.equalTo(containerView.snp.bottom).inset(2)
        }
    }
}


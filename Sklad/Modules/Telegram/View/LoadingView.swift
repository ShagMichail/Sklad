//
//  LoadView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//


import UIKit
import SnapKit

final class LoadingView: UIView {
    
    lazy var isLoading: Bool = false
    
    private lazy var displayLabel: UILabel = {
        let label = UILabel()
        label.text = "Собираем информацию!"
        label.numberOfLines = 2
        label.textAlignment = .center
        return label
    }()
    
    lazy var loadingView: ProgressView = {
        let progress = ProgressView(colors: [.red, .systemGreen, .systemBlue], lineWidth: 5)
        return progress
    }()
    
    required init() {
        super.init(frame: .zero)
        backgroundColor = .white
        addSubviews()
        makeConstraints()
        setupElement()
        
    }
    
    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews() {
        addSubview(loadingView)
        addSubview(displayLabel)
    }
    
    /// Устанавливаем констрейнты
    private func makeConstraints() {
        
        displayLabel.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        loadingView.snp.makeConstraints {
            $0.top.equalTo(displayLabel.snp.bottom).inset(20)
            $0.centerX.centerY.equalToSuperview()
            $0.width.height.equalTo(50)
        }
    }
    
    private func setupElement() {
        loadingView.isAnimating = true
    }
}

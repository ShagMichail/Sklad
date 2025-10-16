//
//  TelegramView.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 11.02.2025.
//

import UIKit

protocol TelegramViewDelegate: AnyObject {
    func didTapBackButton()
    func submitData(telegram: String, completion: @escaping (Bool, String?) -> Void)
    func openTelegram(completion: @escaping (Bool) -> Void)
}

class TelegramView: UIView {
    
//    var timer: Timer?
    private weak var delegate: TelegramViewDelegate?

    private let loadingView = LoadingView()
    private lazy var formView = FormView(delegate: self)
    private lazy var telegramStepView = TelegramStepView(delegate: self)
    lazy var telegramFriendsView = UserFriendsView()
    
    private lazy var headerView: HeaderView = {
        var view = HeaderView()
        view.titleLabel.text = "Сбор данных"
        view.rightButton.removeFromSuperview()
        view.backgroundColor = .systemBlue
        return view
    }()
    
    init(delegate: TelegramViewDelegate?, delegateCollection: UserFriendsViewViewDelegate?) {
        super.init(frame: .zero)
        self.delegate = delegate
        telegramFriendsView.configure(delegate: delegateCollection)
        addSubviews()
        setupView()
        setupElement()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews(){
        addSubview(formView)
        addSubview(telegramStepView)
        addSubview(loadingView)
        addSubview(telegramFriendsView)
        addSubview(headerView)
    }
    
    private func setupView(){
        backgroundColor = .white
        loadingView.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)
        telegramStepView.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)
        telegramFriendsView.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)
    }
    
    
    private func setupElement() {
        headerView.leftButton.addTarget(self, action: #selector(didTapBackButton), for: .touchUpInside)
    }
    
    private func setupLayout(){
        
        headerView.snp.makeConstraints {
            $0.top.equalTo(0)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(120)
        }
        
        formView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).offset(30)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(180)
        }
        
        loadingView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).offset(30)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(180)
        }
        
        telegramStepView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom).offset(30)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.height.equalTo(180)
        }
        
        telegramFriendsView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom) //.offset(30)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.bottom.equalTo(0)
        }
    }
    
    @objc
    func didTapBackButton() {
        delegate?.didTapBackButton()
    }
}

extension TelegramView: FormViewDelegate {
    @objc func timerFired() {
        // Код, который выполнится через 30 секунд
        print("Таймер сработал!")
        
        // Здесь вы можете добавить любую логику, которую хотите выполнить
    }
    
    func submitData(telegram: String) {
        delegate?.submitData(telegram: telegram) { [weak self] success, message in
            guard let self = self else { return }
            if success {
                if self.formView.alpha == 1 {
                    // Анимация уезжающей первой UIView
                    UIView.animate(withDuration: 0.5, animations: {
                        self.formView.transform = CGAffineTransform(translationX: 0, y: -self.formView.frame.height) // Уезжает вверх
                        self.formView.alpha = 0 // Скрываем первую UIView
                    }) { _ in
                        // После завершения анимации показываем вторую UIView
                        UIView.animate(withDuration: 0.5) {
                            self.telegramStepView.transform = .identity // Возвращаем вторую UIView в исходное положение
                            self.telegramStepView.alpha = 1 // Показываем вторую UIView
                        }
                    }
                }
            }
        }
    }
}

extension TelegramView: TelegramStepViewDelegate {
    func openTelegram() {
        if telegramStepView.alpha == 1 {
            // Анимация уезжающей первой UIView
            UIView.animate(withDuration: 0.5, animations: {
                self.telegramStepView.transform = CGAffineTransform(translationX: 0, y: -self.telegramStepView.frame.height) // Уезжает вверх
                self.telegramStepView.alpha = 0 // Скрываем первую UIView
            }) { _ in
                // После завершения анимации показываем вторую UIView
                UIView.animate(withDuration: 0.5) {
                    self.loadingView.transform = .identity // Возвращаем вторую UIView в исходное положение
                    self.loadingView.alpha = 1 // Показываем вторую UIView
                    self.delegate?.openTelegram() { success in
                        if success {
                            if self.loadingView.alpha == 1 {
                                // Анимация уезжающей первой UIView
                                UIView.animate(withDuration: 0.5, animations: {
                                    self.loadingView.transform = CGAffineTransform(translationX: 0, y: -self.loadingView.frame.height) // Уезжает вверх
                                    self.loadingView.alpha = 0 // Скрываем первую UIView
                                }) { _ in
                                    // После завершения анимации показываем вторую UIView
                                    UIView.animate(withDuration: 0.5) {
                                        self.telegramFriendsView.transform = .identity // Возвращаем вторую UIView в исходное положение
                                        self.telegramFriendsView.alpha = 1 // Показываем вторую UIView
//                                        self.telegramFriendsView.collectionView.reloadData()
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

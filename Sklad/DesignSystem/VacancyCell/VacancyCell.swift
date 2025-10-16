//
//  VacancyCell.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 13.03.2025.
//

import UIKit
import SnapKit

class VacancyCell: UICollectionViewCell {
    
    private let vacancyLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.font = .systemFont(ofSize: 26, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    private let salaryLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.font = .systemFont(ofSize: 26, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    private let companyLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.font = .systemFont(ofSize: 18, weight: .regular)
        label.textAlignment = .left
        label.numberOfLines = 2
        return label
    }()
    
    private let cityLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.font = .systemFont(ofSize: 18, weight: .regular)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    private let companyRatingLabel = ImageLabelView()
    private let experienceLabel = ImageLabelView()
    
    private let datePublicationLabel: UILabel = {
        var label = UILabel()
        label.textColor = UIColor.black
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    private let responseButton = CustomButton()

    private let companyHStack: UIStackView = {
        var hStack = UIStackView()
        hStack.axis = .horizontal
        hStack.distribution = .fill
        hStack.alignment = .top
        hStack.spacing = 8
        return hStack
    }()
    
    private let companyVStack: UIStackView = {
        var vStack = UIStackView()
        vStack.axis = .vertical
        vStack.distribution = .fill
        vStack.alignment = .leading
        vStack.spacing = 5
        return vStack
    }()
    
    private let conditionsImageLabel = ImageLabelView()
    
    private let companyImageView = UIImageView()

    
    private let containerView: UIView = {
        var view = UIView()
        view.backgroundColor = .white
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOffset = CGSize(width: 0.0, height: 10.0)
        view.layer.shadowOpacity = 0.3
        view.layer.shadowRadius = 10
        view.layer.cornerRadius = 20
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupElements()
    }
    required init?(coder: NSCoder) {
        super .init(coder: coder)
    }
    
    func setupElements() {
        companyImageView.setContentHuggingPriority(.required, for: .horizontal)
//        conditionsHStack.setContentHuggingPriority(.required, for: .horizontal)
    }

    func configure(model: VacancyCellModel, buttonModel: CustomButtonModel?){
        self.vacancyLabel.text = model.vacancyName
        self.salaryLabel.text = model.salary
        self.companyImageView.image = model.companyImage
        self.companyLabel.text = model.companyName
        self.cityLabel.text = model.city
        self.datePublicationLabel.text = model.datePublication
        
        self.experienceLabel.configure(model: model.experienceModel)
        self.companyRatingLabel.configure(model: model.companyRatingModel)
        self.responseButton.configure(model: buttonModel)
        
        self.conditionsImageLabel.configure(model: model.conditionModel)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        setupLayuot()
    }
    
    private func setupViews() {
        contentView.addSubview(containerView)
        containerView.addSubview(vacancyLabel)
        containerView.addSubview(salaryLabel)
        containerView.addSubview(companyHStack)
        companyHStack.addArrangedSubview(companyImageView)
        companyHStack.addArrangedSubview(companyVStack)
        companyVStack.addArrangedSubview(companyLabel)
        companyVStack.addArrangedSubview(cityLabel)
        containerView.addSubview(companyRatingLabel)
        containerView.addSubview(experienceLabel)
        containerView.addSubview(conditionsImageLabel)
        containerView.addSubview(datePublicationLabel)
        containerView.addSubview(responseButton)
    }
}

extension VacancyCell {
    
    func setupLayuot() {
        containerView.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide).inset(5)
            $0.leading.equalTo(safeAreaLayoutGuide).inset(5)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(5)
            $0.trailing.equalTo(safeAreaLayoutGuide).inset(5)
        }
        
        vacancyLabel.snp.makeConstraints {
            $0.top.equalTo(containerView.snp.top).offset(10)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.equalTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(salaryLabel.snp.top).offset(-15)
        }
        
        salaryLabel.snp.makeConstraints {
            $0.top.equalTo(vacancyLabel.snp.bottom).offset(15)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.equalTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(companyHStack.snp.top).offset(-20)
        }
        
        companyHStack.snp.makeConstraints {
            $0.top.equalTo(salaryLabel.snp.bottom).offset(20)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.equalTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(companyRatingLabel.snp.top).offset(-10)
        }
        
        companyImageView.snp.makeConstraints {
            $0.height.equalTo(45)
            $0.width.equalTo(companyImageView.snp.height)
        }
        
        companyRatingLabel.snp.makeConstraints {
            $0.top.equalTo(companyHStack.snp.bottom).offset(10)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.lessThanOrEqualTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(experienceLabel.snp.top).offset(-20)
        }
        
        experienceLabel.snp.makeConstraints {
            $0.top.equalTo(companyRatingLabel.snp.bottom).offset(20)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.lessThanOrEqualTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(conditionsImageLabel.snp.top).offset(-20)
        }
        
        conditionsImageLabel.snp.makeConstraints {
            $0.top.equalTo(experienceLabel.snp.bottom).offset(20)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.lessThanOrEqualTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(datePublicationLabel.snp.top).offset(-20)
        }
        
        
        datePublicationLabel.snp.makeConstraints {
            $0.top.equalTo(conditionsImageLabel.snp.bottom).offset(20)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.equalTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(responseButton.snp.top).offset(-20)
        }
        
        responseButton.snp.makeConstraints {
            $0.top.equalTo(datePublicationLabel.snp.bottom).offset(20)
            $0.leading.equalTo(containerView.snp.leading).offset(15)
            $0.trailing.equalTo(containerView.snp.trailing).offset(-15)
            $0.bottom.equalTo(containerView.snp.bottom).offset(-15)
        }
    }
}

extension VacancyCell {
    
    static var nib  : UINib{
        return UINib(nibName: identifire, bundle: nil)
    }
    
    static var identifire : String{
        return String(describing: self)
    }
}

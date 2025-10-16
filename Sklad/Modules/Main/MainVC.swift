//
//  ViewController.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 15.11.2024.
//

import UIKit
import SnapKit

class MainVC: UIViewController {
    
    private lazy var contentView = MainView(delegate: self, headerModel: HeaderViewModel(text: "Вакансии", font: .systemFont(ofSize: 30), background: nil, delegate: nil, removeLeftButton: true, removeRightButton: true))
    private var viewModel = MainViewModel()
    
    override func loadView() {
        view = contentView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavBar()
    }
    
    private func setupNavBar() {
        navigationController?.navigationBar.isHidden = true
    }

    func showAlert() {
        // Создаем экземпляр UIAlertController
        let alert = UIAlertController(title: "Telegram",
                                      message: "Соберем ваших близких?",
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel, handler: nil))
        
        self.present(alert, animated: true, completion: nil)
    }
    
    func calculateCellHeight(for cellData: VacancyCellModel, cellWidth: CGFloat) -> CGFloat {
        var totalHeight: CGFloat = 0.0
        
        // Предположим, что у вас есть модель данных для ячейки
        let vacancyName = cellData.vacancyName
        let salary = cellData.salary
        let companyName = cellData.companyName
        let city = cellData.city
        let datePublication = cellData.datePublication
        
        let experienceModel = cellData.experienceModel
        let companyRatingModel = cellData.companyRatingModel
        let conditionModel = cellData.conditionModel
        let responceModel = cellData.responceModel
        
        var companyHeight: CGFloat = 0.0
        
        // Отступы
        let padding: CGFloat = 20.0
        let interItem10Spacing: CGFloat = 10.0
        let interItem15Spacing: CGFloat = 15.0
        let interItem20Spacing: CGFloat = 20.0
        let buttonHeight: CGFloat = 40.0
        
        // Ширина контента
        let contentWidth = cellWidth - 2 * padding
        
        // Высота названия вакансии
        let vacancyNameFont = UIFont.systemFont(ofSize: 26, weight: .bold)
        totalHeight += interItem15Spacing + vacancyName.height(withConstrainedWidth: contentWidth, font: vacancyNameFont)
        
        // Высота зарплаты
        let salaryFont = UIFont.systemFont(ofSize: 26, weight: .bold)
        totalHeight += interItem15Spacing + salary.height(withConstrainedWidth: contentWidth, font: salaryFont)
        
        // Высота названия компании
        let companyNameFont = UIFont.systemFont(ofSize: 18, weight: .regular)
        let companyNameHeight = companyName.height(withConstrainedWidth: contentWidth, font: companyNameFont)
        
        // Высота города
        let cityFont = UIFont.systemFont(ofSize: 18, weight: .regular)
        let cityHeight = city.height(withConstrainedWidth: contentWidth, font: cityFont)
        
        if (companyNameHeight + 8.0 + cityHeight) < 45.0 {
            totalHeight += interItem20Spacing + 45.0
        } else {
            totalHeight += interItem20Spacing + companyNameHeight + 8.0 + cityHeight
        }
        
        if let companyRatingModel = companyRatingModel {
            totalHeight += interItem10Spacing + companyRatingModel.text.height(withConstrainedWidth: contentWidth, font: companyRatingModel.font)
        }
        
        if let experienceModel = experienceModel {
            totalHeight += 24.0 + experienceModel.text.height(withConstrainedWidth: contentWidth, font: experienceModel.font)
        }
        
        if let conditionModel = conditionModel {
            totalHeight += 24.0 + conditionModel.text.height(withConstrainedWidth: contentWidth, font: conditionModel.font)
        }
        
        // Высота названия вакансии
        let datePublicationFont = UIFont.systemFont(ofSize: 16, weight: .light)
        totalHeight += 24.0 + datePublication.height(withConstrainedWidth: contentWidth, font: datePublicationFont)
        
        totalHeight += interItem20Spacing + buttonHeight + interItem20Spacing
        
        return totalHeight
    }
}


// Расширение для расчета высоты текста
extension String {
    func height(withConstrainedWidth width: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = self.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        return ceil(boundingBox.height)
    }
}

// MARK: - UICollectionViewDataSource
extension MainVC: MainViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.vacancyList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: VacancyCell.identifire, for: indexPath) as? VacancyCell else { return UICollectionViewCell() }
         
        let model = viewModel.vacancyList[indexPath.row]
        
        cell.configure(model: model, buttonModel: CustomButtonModel(text: "Откликнуться", background: .red, delegate: self))
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .init(top: 10, left: 0, bottom: 25, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: Constants.widthCell, height: calculateCellHeight(for: viewModel.vacancyList[indexPath.row], cellWidth: Constants.widthCell))
//        return CGSize(width: Constants.widthCell, height: Constants.heightCell)
    }
}

extension MainVC: CustomButtonDelegate {
    func didTapButton() {
        print("didTapButton")
    }
}


fileprivate struct Constants {
    static let heightCell: CGFloat = 450
    static let widthCell: CGFloat = UIScreen.main.bounds.width - 24
}

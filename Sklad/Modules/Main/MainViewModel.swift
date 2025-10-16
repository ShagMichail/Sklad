//
//  MainViewModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 14.03.2025.
//

import UIKit

class MainViewModel {
    typealias TelegramNameCompletion = (Bool, String?) -> Void
    typealias TelegramFriendsCompletion = (Bool, [UserFriendModel]?, String?) -> Void
    typealias LoginCompletion = (Bool, String?) -> Void
    typealias InformationCompletion = (Bool, UserModel?, UserInfoModel?,  [UserFriendModel]?) -> Void
    
    var showAuthContainer = true
    
    var vacancyList: [VacancyCellModel] = [
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "СБЕР - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Я тут везде пытаюсь но не получается - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подработка", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Ничего не пойму - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Откликнитесь среди первых", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Я понял, фигня какая-то - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Откликнитесь среди первых", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Кто тут? - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Откликнитесь среди первых", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Ну да ну да - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "ОЙййййййоооооо - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Трахххх - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Откликнитесь среди первых", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Кто - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.1", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Что хочешь? РаботатьЮ - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва",
                                     datePublication: "Опубликовано 18 февраля",
                                     experienceModel: ImageLabelModel(text: "от 3 до 6 лет", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "5.0", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil),
        VacancyCellModel(vacancyName: "iOS разработчик",
                                     salary: "от 200.000 до 350.000",
                                     companyName: "Альфа-бфан - соси",
                                     companyImage: UIImage(systemName: "star")!,
                                     city: "Москва, Сакнт-Петербург",
                                     datePublication: "Опубликовано 12 февраля",
                                     experienceModel: ImageLabelModel(text: "Без опыта", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     companyRatingModel: ImageLabelModel(text: "2.5", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .lightGray),
                                     conditionModel: ImageLabelModel(text: "Подходит по навыкам на 71%", font: .systemFont(ofSize: 18, weight: .regular), image: UIImage(systemName: "star")!, background: .green),
                                     responceModel: nil)
    ]
    
    init() {
        let accessToken = UserDefaultsWorker.shared.getAccessToken()
        print(accessToken)
        if !accessToken.token.isEmpty {//&& refreshToken.expiresAt > Date().timestampMillis() {
            showAuthContainer = false
        }
    }
}


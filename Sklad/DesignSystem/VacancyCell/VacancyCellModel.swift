//
//  VacancyCellModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 13.03.2025.
//

import UIKit

struct VacancyCellModel {
    let vacancyName: String
    let salary: String
    let companyName: String
    let companyImage: UIImage
    let city: String
    let datePublication: String
    let experienceModel: ImageLabelModel?
    let companyRatingModel: ImageLabelModel?
    let conditionModel: ImageLabelModel?
    let responceModel: CustomButtonModel?
    
    init(vacancyName: String,
         salary: String,
         companyName: String,
         companyImage: UIImage,
         city: String,
         datePublication: String,
         experienceModel: ImageLabelModel?,
         companyRatingModel: ImageLabelModel?,
         conditionModel: ImageLabelModel?,
         responceModel: CustomButtonModel?)
    {
        self.vacancyName = vacancyName
        self.salary = salary
        self.companyName = companyName
        self.companyImage = companyImage
        self.city = city
        self.datePublication = datePublication
        self.experienceModel = experienceModel
        self.companyRatingModel = companyRatingModel
        self.conditionModel = conditionModel
        self.responceModel = responceModel
    }
}

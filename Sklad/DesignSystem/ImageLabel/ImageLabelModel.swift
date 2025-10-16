//
//  ImageLabelModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 13.03.2025.
//

import UIKit

struct ImageLabelModel {
    let text: String
    let font: UIFont
    let image: UIImage
    let background: UIColor
    
    init(text: String,
         font: UIFont,
         image: UIImage,
         background: UIColor)
    {
        self.text = text
        self.font = font
        self.image = image
        self.background = background
    }
}

//
//  CustomButtonModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 14.03.2025.
//

import UIKit

struct CustomButtonModel {
    let text: String
    let background: UIColor
    let delegate: CustomButtonDelegate?
    
    init(text: String,
         background: UIColor,
         delegate: CustomButtonDelegate?)
    {
        self.text = text
        self.background = background
        self.delegate = delegate
    }
}

//
//  HeaderViewModel.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 14.03.2025.
//

import UIKit

struct HeaderViewModel {
    let text: String
    let font: UIFont
    let background: UIColor?
    let delegate: HeaderViewDelegate?
    let removeLeftButton: Bool?
    let removeRightButton: Bool?
    
    init(text: String,
         font: UIFont,
         background: UIColor?,
         delegate: HeaderViewDelegate?,
         removeLeftButton: Bool?,
         removeRightButton: Bool?)
    {
        self.text = text
        self.font = font
        self.background = background
        self.delegate = delegate
        self.removeLeftButton = removeLeftButton
        self.removeRightButton = removeRightButton
    }
}

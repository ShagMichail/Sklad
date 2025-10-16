//
//  CutomFormFriendsPicker.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 27.02.2025.
//

import UIKit
import SnapKit

protocol CutomFormFriendsPickerDelegat: AnyObject, UIPickerViewDelegate, UIPickerViewDataSource, UITextFieldDelegate {
    
    
    
//    func textFieldDidBeginEditing(_ textField: UITextField)
    
    // MARK: - UIPickerViewDataSource
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int
    
    // MARK: - UIPickerViewDelegate
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String?
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) -> String?
}

class CutomFormFriendsPicker: UIView {
        
    var delegate: CutomFormFriendsPickerDelegat?
    let data = ["Семья", "Друш", "Знакомый", "Коллега"]
    lazy var titleLabel: UILabel = {
        var label = UILabel()
        label.textColor = .gray
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textAlignment = .left
        label.numberOfLines = 0
        return label
    }()
    
    lazy var circleTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Введите профессию друга"
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        tf.textContentType = .name
        tf.keyboardAppearance = .light
        tf.text = "Ios-Разработчик"
        return tf
    }()
    
    lazy var circlePicherView: UIPickerView = {
        let picker = UIPickerView()
        return picker
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(title: String, info: String) {
        titleLabel.text = title
        circleTextField.text = info
        circleTextField.delegate = self
        circlePicherView.delegate = self
        circlePicherView.dataSource = self
//        circlePicherView.isHidden = true
    }
    
    private func addSubviews() {
        addSubview(titleLabel)
        addSubview(circleTextField)
        addSubview(circlePicherView)
    }
    
    private func makeConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalTo(safeAreaLayoutGuide)//.inset(20)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
        }
        
        circleTextField.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).inset(-10)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
//            $0.bottom.equalTo(safeAreaLayoutGuide)//.inset(20)
        }
        
        circlePicherView.snp.makeConstraints {
            $0.top.equalTo(circleTextField.snp.bottom).inset(-10)
            $0.leading.trailing.equalTo(safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(200)
            $0.bottom.equalTo(safeAreaLayoutGuide)//.inset(20)
        }
    }
}


extension CutomFormFriendsPicker: CutomFormFriendsPickerDelegat {
//    func textFieldDidBeginEditing(_ textField: UITextField) {
//        circlePicherView.isHidden = false
//    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        circleTextField.text = data[row] // Устанавливаем выбранное значение в UITextField
//        pickerView.isHidden = true
        return data[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) -> String? {
        return data[row]
    }
}

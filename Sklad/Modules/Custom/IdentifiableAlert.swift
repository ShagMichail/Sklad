//
//  IdentifiableAlert.swift
//  Sklad
//
//  Created by Михаил Шаговитов on 21.02.2025.
//

import Foundation
import UIKit
//import SwiftUI

struct IdentifiableAlert: Identifiable {
    var id: String
//    var alert: () -> Alert
    
    static func build(id: String, title: String, message: String) -> IdentifiableAlert {
        return IdentifiableAlert(id: id)
//        return IdentifiableAlert(id: id, alert: {
//            UIAlertView(title: <#T##String#>, message: <#T##String#>)
//            Alert(
//                title: Text(LocalizedStringKey(title)),
//                message: Text(message)
//            )
//        })
    }
    
    static func buildForError(id: String, message: String) -> IdentifiableAlert {
        return IdentifiableAlert(id: id)
//        return IdentifiableAlert(id: id, alert: {
//            Alert(
//                title: Text("An error has occured"),
//                message: Text(message)
//            )
//        })
    }
    
    static func networkError() -> IdentifiableAlert {
        return buildForError(id: "network_err", message: "Please check your internet connection and try again")
    }
}

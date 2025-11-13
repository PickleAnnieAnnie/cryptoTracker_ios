//
//  UIApplication.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import Foundation
import SwiftUI


extension UIApplication{
    
    func endEditing(){
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

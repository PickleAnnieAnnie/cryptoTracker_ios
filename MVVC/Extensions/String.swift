//
//  String.swift
//  MVVC
//
//  Created by Annie on 12/11/2025.
//

import Foundation

extension String{
    
    var removeHTMLCode:String{
        return self.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }
}

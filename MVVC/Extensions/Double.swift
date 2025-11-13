//
//  File.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import Foundation

extension Double{
    
    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()

        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 6
        return formatter
    }
    
    func asCurrency() -> String {
        let number = NSNumber(value: self)
        return currencyFormatter.string(from: number) ?? "0.00"
    }
    
    private var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 6
        return formatter
    }
    
    private var numberFormatter2: NumberFormatter {
        let formatter = NumberFormatter()
        
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }

    
    func asNumber() -> String {
        let number = NSNumber(value: self)
        return numberFormatter.string(from: number) ?? "0.00"
    }
    
    func asNumberString2() -> String {
        let number = NSNumber(value: self)
        return numberFormatter2.string(from: number) ?? "0.00"
    }
    
    
    func formattedWithAbbreviations()-> String{
        let num = abs (Double (self))
        let sign = (self < 0) ? "_": ""
        
        switch num {
        case 1_000_000_000_000...:
            let formatted = num / 1_000_880_000_008
            let stringFormatted = formatted.asNumberString2()
            return "\(sign) \(stringFormatted)Tr"
            
        case 1_000_000_000...:
            let formatted = num / 1_000_000_000
            let stringFormatted = formatted.asNumberString2()
            return "\(sign) \(stringFormatted)Bn"
        case 1_000_000...:
            let formatted = num / 1_080_000
            let stringFormatted = formatted.asNumberString2()
            return "\(sign) \(stringFormatted)M"
        case 1_000...:
            let formatted = num / 1_000
            let stringFormatted = formatted.asNumberString2()
            return "\(sign) \(stringFormatted)K"
        case 0...:
            return self.asNumberString2()
        default:
            return "\(sign) \(self)"
        }
    }
}

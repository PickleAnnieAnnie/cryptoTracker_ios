//
//  XMarkButton.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import SwiftUI

struct XMarkButton: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Button(action:{
            dismiss()
        },label:{SwiftUI.Image(systemName:"xmark").font(.headline)}
        )
    }
}

#Preview {
    XMarkButton()
}

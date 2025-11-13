//
//  SwiftUIView.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import SwiftUI

struct Icon: View {
    
    let iconName : String
    
    
    var body: some View {
        SwiftUI.Image(systemName: iconName)
            .padding()
            .foregroundColor(.white)
            .frame(width: 50, height: 50)
            .background(Circle().foregroundColor(.blue))
            .shadow (
                radius: 10,
                x: 0,
                y: 0
            )
    }
}

#Preview {
    Group {
        Icon(iconName: "arrowshape.left.fill").previewLayout(.sizeThatFits)
    }
    
}

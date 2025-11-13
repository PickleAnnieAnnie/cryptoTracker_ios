//
//  iconAnimation.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import SwiftUI

struct iconAnimation: View {
    
    @Binding var animate: Bool
     
    var body: some View {
        Circle()
            .stroke(lineWidth:15.0)
            .scale(animate ? 1.0 : 0.0)
        //.animation(.easeOut(duration: animate ? 10.0: 0.0), value: animate)
            .opacity(animate ? 0.0 : 1.0)
            .onAppear()
    }
}

#Preview {
    
    iconAnimation(animate: .constant(false))
        .frame(width: 100, height: 100)
}

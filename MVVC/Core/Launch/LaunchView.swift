//
//  LaunchView.swift
//  MVVC
//
//  Created by Annie on 13/11/2025.
//

import SwiftUI

struct LaunchView: View {
    
    @Binding var showLaunchView: Bool
    
    var body: some View {
        
        ZStack{
            Color.black
            if showLaunchView {
                HStack{
                    Text("Loading...").foregroundColor(Color.white)
                }
            }
        }.ignoresSafeArea()
        .onAppear() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                showLaunchView.toggle()
            }
            
        }
        /*
        .onDisappear(){
            DispatchQueue.main.asyncAfter(deadline: .now() + 120) {
                showLaunchView.toggle()
            }
           
        }
         */
    }
}

struct LaunchView_Previews: PreviewProvider {
    static var previews: some View {
        LaunchView(showLaunchView: .constant(true))
    }
}

//
//  SettingView.swift
//  MVVC
//
//  Created by Annie on 12/11/2025.
//

import SwiftUI

struct SettingView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List{
                Section(header: Text("Credit")){
                    VStack(alignment: .leading){
                        SwiftUI.Image(systemName:"person")
                            .background(Circle().frame(width: 50, height: 50))
                            .frame(width: 60, height: 60)
                        Text("MVVC Structure")
                        Text("This the app created by Annie and followed by a tutorial on SwiftUI").font(.callout).fontWeight(.medium).foregroundColor(Color.gray)
                    }
                    .padding(.vertical)
                }
                
                
            }
            .font(.headline)
            .listStyle(GroupedListStyle())
            .navigationBarTitle("Setting")
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading){
                    Button(action:{
                        dismiss()
                    },label:{SwiftUI.Image(systemName:"xmark").font(.headline)}
                    
                    )
                }
            }
            
            
        }
        
        
        
    }
}

#Preview {
    NavigationView{
        SettingView()
    }
}

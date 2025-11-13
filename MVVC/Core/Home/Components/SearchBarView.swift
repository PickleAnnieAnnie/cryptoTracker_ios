//
//  SearchBarView.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import SwiftUI

struct SearchBarView: View {
    
    //reusable to connect to outside , not use enviorement object
    @Binding var searchText : String
    
    var body: some View {
        HStack{
            SwiftUI.Image(systemName: "magnifyingglass")
                .foregroundColor(
                    searchText.isEmpty ? Color.gray : Color.blue
                )
            TextField("Search By name or id", text: $searchText)
                .foregroundStyle(Color.gray)
                .disableAutocorrection(true)
                .overlay(
                    SwiftUI.Image(systemName: "xmark.circle.fill")
                        .padding().offset(x:10)
                        .opacity(searchText.isEmpty ? 0 : 1)
                        .onTapGesture {
                            UIApplication.shared.endEditing()
                            searchText = ""
                        },
                    alignment: .trailing
                )
            
            
        }
        .font(.headline)
        .padding()
        .background(
            RoundedRectangle(cornerRadius:25)
            .fill(Color.white)
            .shadow(color:Color.gray.opacity(0.15),
                    radius:10,x:0,y:10)
        )
        .padding()
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}

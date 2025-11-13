//
//  HomeStatsView.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import SwiftUI

struct HomeStatsView: View {
    
    @EnvironmentObject private var vm:HomeViewModel
    
    private let gridRows: [GridItem] = Array(repeating: GridItem(.flexible(), spacing: 10), count: 1)
    
    var body: some View {
        
            GeometryReader{  geo in
                LazyHGrid(rows: gridRows, spacing: 10){
                    ForEach(vm.statistics){ stat  in
                        StatisticView(stat: stat).frame(width: geo.size.width/3.5 )
                    }
                }
                .padding()
                .frame(width:geo.size.width)
                .background(Color.clear)
                
            }
            
        
    }
}

struct HomeStatsView_Previews: PreviewProvider {
    static var previews: some View {
        Group{
            HomeStatsView()
                .environmentObject(dev.homeVM)
           
        }
    }
}

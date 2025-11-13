//
//  MVVCApp.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import SwiftUI

@main
struct MVVCApp: App {
    
    @StateObject private var vm = HomeViewModel()
    @State private var showLaunchView: Bool = true
    init(){
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor(Color.blue)]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor(Color.blue)]
    }
    var body: some Scene {
        WindowGroup {
            ZStack{
                NavigationView{
                    HomeView().ignoresSafeArea(edges: .all)
                }.environmentObject(vm)
                
                ZStack{
                    if showLaunchView {
                        LaunchView(showLaunchView: $showLaunchView)
                            .transition(.move(edge: .leading))
                    }
                }.zIndex(2.0)
            }
            
        }
            
    }
}

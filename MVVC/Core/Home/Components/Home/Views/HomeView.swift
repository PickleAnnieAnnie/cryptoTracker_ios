//
//  ContentView.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject private var vm: HomeViewModel
    @State private var isOn: Bool = false
    @State private var showPortfolioView : Bool = false
    
    @State private var selectedCoin:CoinModel?=nil
    @State private var showCoinDetailView : Bool = false
    @State private var showSettingView : Bool = false
    
    
      
    var body: some View {
        
        NavigationStack{
           
            ZStack{
               
            
                    Color.clear.sheet(isPresented: $showPortfolioView) {
                        PortfolioView().environmentObject(vm)
                    }
                    //new enviorement for sheet object
                    VStack{
                        
                        homeHeader
                        HomeStatsView().frame(height:50)
                        // connect back to enviorement HomeViewModel , use $ to bind to homeviewmodel
                        SearchBarView(searchText: $vm.searchbarText)
                        columnHeader
                        
                        if isOn {
                            myCoinList
                                .transition(.move(edge: .leading))
                        }
                        if !isOn{
                            coinList
                                .transition(.move(edge: .trailing))
                        }
                        Spacer(minLength: 0)
                    }
                    .sheet(isPresented: $showSettingView) {
                        SettingView().environmentObject(vm)
                    }
                
                
                
               
            }
            
        }
    }
    
  
}


struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        
        HomeView().environmentObject(dev.homeVM)
    }
}

extension HomeView{
    private var homeHeader: some View {
        
        HStack {
            Icon(iconName: isOn ? "plus" : "info")
                .animation(nil)
                .background(iconAnimation(animate: $isOn))
                .onTapGesture{
                    if isOn{
                        showPortfolioView.toggle()
                    }
                    else{
                        showSettingView.toggle()
                    }
                }
            Spacer()
            Text(isOn ?
                 "My Coin List" : "Coin List").font(.headline).fontWeight(.bold).animation(nil)
            Spacer()
            Icon(iconName: "chevron.right")
                .rotationEffect(Angle(degrees: isOn ? 180 : 0))
                .onTapGesture {
                    withAnimation(.spring()){
                        isOn.toggle()
                    }
                }
        }
        .padding(.horizontal)
    }
    
    private var coinList: some View {
        
        VStack{
            //NavigationView {
                List{
                    ForEach(vm.allCoins){
                        coin in
                        RowView(coin: coin, isOn: false)
                            .listRowInsets(.init(top: 10, leading: 0, bottom: 10, trailing: 0))
                            .onTapGesture {
                                segue(coin:coin)
                            }
                    }
                }
                .navigationDestination(isPresented: $showCoinDetailView) {
                    DetailLoadingView(coin: $selectedCoin)
                }
                .listStyle(PlainListStyle())
        }
        
    }
    
    private func segue(coin:CoinModel){
        print("isOn",isOn)
        showCoinDetailView.toggle()
        selectedCoin=coin
        print("isOn",isOn)
    }
        
    private var myCoinList: some View {
        VStack{
            List{
                ForEach(vm.profolioCoins){
                    //because its from nagviation view so can use navigationLink
                    coin in
                   
                        RowView(coin: coin, isOn: true)
                            .listRowInsets(.init(top: 10, leading: 10, bottom: 10, trailing: 0))
                        
                }
            }
            .listStyle(PlainListStyle())
        }
    }
    
    private var columnHeader:some View{
        VStack{
            
            GeometryReader{ geo in
                HStack {
                    HStack{
                        Text("Coin")
                        SwiftUI.Image(systemName: "chevron.down")
                            .opacity((vm.sortOption == .rank || vm.sortOption == .rankReverse) ? 1.0 : 0.0)
                            .rotationEffect(Angle(degrees: vm.sortOption == .rank ? 0:180))
                    }.onTapGesture {
                        vm.sortOption = vm.sortOption == .rank ? .rankReverse : .rank
                    }
                    Spacer()
                    if isOn{
                        HStack{
                            Text("Holdings").animation(nil)
                            SwiftUI.Image(systemName: "chevron.down")
                                .opacity(
                                    (vm.sortOption == .holdings || vm.sortOption == .holdingsReverse) ? 1.0 : 0.0)
                                .rotationEffect(Angle(degrees: vm.sortOption == .holdings ? 0:180))
                        }.onTapGesture {
                            vm.sortOption = vm.sortOption == .holdings ? .holdingsReverse : .holdings
                        }
                    }
                    HStack{
                        Text("Price")
                            .frame(
                                width: geo.size.width/3.5 ,
                                alignment:.trailing
                            )
                        SwiftUI.Image(systemName: "chevron.down").opacity(
                            (vm.sortOption == .price || vm.sortOption == .priceReverse) ? 1.0 : 0.0)
                        .rotationEffect(Angle(degrees: vm.sortOption == .price ? 0:180))
                    }.onTapGesture {
                        vm.sortOption = vm.sortOption == .price ? .priceReverse : .price
                    }
                    
                    Button(action: {
                        withAnimation(.linear(duration: 2.0)){
                            vm.reloadData()
                        }
                    } ,label: {SwiftUI.Image(systemName: "gobackward")}
                    )
                    .rotationEffect(Angle(degrees: vm.isLoading ? 360:0), anchor: .center)
                }
            
            }.frame(height:20)
                .font(.caption)
                .padding(.horizontal)
            
        
        }
    }
}

//
//  PotfolioView.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import SwiftUI

struct PortfolioView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject private var vm: HomeViewModel
    @State private var selectedCoin: CoinModel? = nil
    @State private var inputText: String  = ""
    @State private var showCheckmark: Bool = false
    
    // Define 3 flexible rows for the horizontal grid
    private let gridRows: [GridItem] = Array(repeating: GridItem(.flexible(), spacing: 10), count: 1)
    
    var body: some View {
        
        NavigationView{
            ScrollView{
                VStack{
                    SearchBarView(searchText: $vm.searchbarText)
                    coinLogoList
                }
                if selectedCoin != nil {
                    poftofolioInput
                }
            }.navigationTitle("Edit Portfolio")
                .toolbar(
                    content: {
                    ToolbarItem(placement: .navigationBarLeading ){
                        //XMarkButton()
                        
                        Button(action:{
                            dismiss()
                        },label:{SwiftUI.Image(systemName:"xmark").font(.headline)}
                        )
                        
                    }.sharedBackgroundVisibility(Visibility.hidden)
                     ToolbarItem(placement: .navigationBarTrailing){
                        trailingButton
                    }.sharedBackgroundVisibility(Visibility.hidden)
                })
        }
        
    }
}

/*
 #Preview {
 PortfolioView()
 }
 */
extension PortfolioView {
    
    private var trailingButton: some View {
       
        
        HStack(spacing:10) {
            
            
            let condition = (selectedCoin != nil &&
                             !inputText.isEmpty &&
                             Double(inputText) != nil &&
                             selectedCoin!.currentHolding != Double(inputText)!)
            
            SwiftUI.Image(systemName:"checkmark").opacity(showCheckmark ? 1.0:0.0)
            Button(action:{
                saveButtonTapped()
            },label:{Text("Save")})
            .opacity( condition ? 1.0: 0.0 )
            
            
        }
    }
    
    private var poftofolioInput: some View {
        VStack(alignment: .leading,spacing:0){
            VStack{
                HStack(spacing:20){
                    Text("Current price  \(selectedCoin?.name.uppercased() ?? "" ):").font(.headline)
                    Spacer()
                    Text(selectedCoin?.currentPrice.asCurrency() ?? "")
                }.padding()
            }
            
            Divider()
            VStack{
                HStack(spacing:20) {
                    Text("Amount Hoding:").font(.headline)
                    Spacer()
                    //Text(selectedCoin?.currentPrice.asCurrency() ?? "")
                    
                    TextField("Ex 1.4" ,text: $inputText)
                        .multilineTextAlignment(.trailing)
                        .keyboardType(.decimalPad)
                    
                    
                }.padding()
            }
            
            Divider()
            HStack{
                Text("Amount in your portfolio:").font(.headline)
                Spacer()
                Text(getCurrentPrice().asCurrency())
                
            }.padding()
        }
        
    }
    
    private var coinLogoList: some View {
        ScrollView(.horizontal, showsIndicators: false){
            LazyHGrid(rows: gridRows, spacing: 10){
                ForEach(vm.searchbarText.isEmpty ? vm.profolioCoins: vm.allCoins){ coin in
                    
                    CoinLogoView(coin: coin)
                        .frame(width: 75)
                        .padding(5)
                        .onTapGesture{
                            withAnimation(.easeIn){
                                updateCurrentCoin(coin :coin)
                            }
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(
                                    selectedCoin?.id == coin.id
                                    ? Color.green
                                    : Color.black.opacity(0.2),
                                    lineWidth: 1
                                )
                        )
                }
            }
            .padding(.horizontal)
        }
    }
    
    private func updateCurrentCoin(coin :CoinModel){
        
        selectedCoin = coin
        if let profolioCoins = vm.profolioCoins.first(
            where: { $0.id == coin.id}),
           let amount = profolioCoins.currentHolding {
                inputText = "\(amount)"
            }
        else{
            inputText = "0"
        }
        
    }
    
    private func getCurrentPrice()->Double {
        if let quantity = Double(inputText) {
            return
             Double(quantity * (selectedCoin?.currentPrice ?? 0))
        }
        return 0
    }
    
    private func saveButtonTapped(){
        
        guard let coin = selectedCoin,
              let amount = Double(inputText)
             else { return }
        
        vm.updatePortfolio(coin: coin, amount: amount)
        
        withAnimation(.easeIn) {
            showCheckmark = true
            removeSelectedCoin()
        }
        
        UIApplication.shared.endEditing()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0 ) {
            withAnimation(.easeOut) {
                showCheckmark = false
            }
        }
        
    }
    
    private func removeSelectedCoin() {
        selectedCoin = nil
        vm.searchbarText = ""
    }
    
}

struct PortfolioView_Previews: PreviewProvider {
    static var previews: some View {
        PortfolioView().environmentObject(dev.homeVM)
    }
}


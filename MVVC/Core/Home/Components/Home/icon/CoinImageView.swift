//
//  CoinImageView.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import SwiftUI
import Combine


struct CoinImageView: View {
    
    @StateObject var vm: CoinImageViewModel
    
    init(coin:CoinModel){
        _vm = StateObject(wrappedValue: CoinImageViewModel(coin:coin))
    }
    
    var body: some View {
        ZStack {
            if let coinImage = vm.coinImage {
                SwiftUI.Image(uiImage : coinImage)
                    .resizable().scaledToFit()
                
            }
            else if vm.isLoading {
                ProgressView()
            }
            else {
                SwiftUI.Image(systemName:"questionmark")
                    .foregroundColor(Color.gray)
            }
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    
    static var previews: some View {
        CoinImageView(coin: dev.coin)
    }
}

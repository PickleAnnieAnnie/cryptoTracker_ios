//
//  CoinLogoView.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import SwiftUI

struct CoinLogoView: View {
    
    let coin:CoinModel
    
    var body: some View {
        VStack{
            CoinImageView(coin: coin)
                .frame(width: 50, height: 50)
            Text(coin.symbol.uppercased())
                .font(.headline)
                .minimumScaleFactor(0.5)
            Text(coin.name.uppercased())
                .font(.caption)
               
        }
    }
}

struct CoinLogoView_Previews: PreviewProvider {
    static var previews: some View {
        CoinLogoView(coin:dev.coin)
    }
}

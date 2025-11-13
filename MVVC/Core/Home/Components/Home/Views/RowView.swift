//
//  ListItemView.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import SwiftUI

struct RowView: View {
    
    let coin : CoinModel
    let isOn : Bool
    
    var body: some View {
        GeometryReader { geometry in
            HStack(){
                leftColumn
                Spacer()
                if isOn{
                    centerColumn
                }
                rightColumn
                    //.frame(width: geometry.size.width / 3.5)
            }
            .padding(.horizontal)
            .background(Color.green.opacity(0.0001))
        }
        .frame(height: 60) // give RowView a reasonable fixed height so GeometryReader doesn’t expand infinitely
    }
}

struct RowView_Previews: PreviewProvider {
    static var previews: some View {
        RowView(coin: dev.coin,isOn: true).previewLayout(.sizeThatFits)
    }
    
}

extension RowView {
    
    private var leftColumn: some View {
        HStack{
            Text("\(Int(coin.marketCapRank ?? 0))")
                .font(.caption)
                .frame(minHeight:30)
            CoinImageView(coin:coin)
            Text("\(coin.symbol.uppercased())")
                .font(.headline)
                .foregroundStyle(Color(.placeholderText))
                .frame(minHeight:30)
        }
        
    }
    
    private var centerColumn: some View {
        VStack(alignment: .trailing){
            Text((coin.currentHoldingValue ?? 0).asNumberString2())
                .bold()
            Text((coin.currentHolding ?? 0).asNumberString2())
                .bold().foregroundStyle(Color.brown)
                .padding(.leading)
                
        }
        
    }
    
    private var rightColumn: some View {
        VStack(alignment: .trailing){
            Text((coin.currentPrice ?? 0).asCurrency())
                .bold()
            Text((coin.priceChangePercentage24H ?? 0).asNumberString2() + "%")
                .foregroundColor(
                    (coin.priceChangePercentage24H ?? 0) >= 0 ?
                    Color.green:
                    Color.red
                )
            
        }
        
    }
}

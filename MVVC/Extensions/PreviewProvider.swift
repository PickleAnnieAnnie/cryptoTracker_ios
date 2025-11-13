//
//  PreviewProvider.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import Foundation
import SwiftUI

extension PreviewProvider {
    
    static var dev: DeveloperPreview {
        return DeveloperPreview.instance
    }
}

class DeveloperPreview {
    
    static let instance = DeveloperPreview()
    init(){}
    
    let homeVM = HomeViewModel()
    let coin = CoinModel(
        id: "bitcoin",
        symbol: "btc",
        name: "Bitcoin",
        image: "https://coin-images.coingecko.com/coins/images/1/large/bitcoin.png?1696501400",
        currentPrice: 102357,
        marketCap: 2041985452984,
        marketCapRank: 1,
        fullyDilutedValuation: 2041988933779,
        totalVolume: 89255270408,
        high24H: 103956,
        low24H: 99377,
        priceChange24H: 397.91,
        priceChangePercentage24H: 0.39027,
        marketCapChange24H: 7529564552,
        marketCapChangePercentage24H: 0.3701,
        circulatingSupply: 19945875,
        totalSupply: 19945909,
        maxSupply: 21000000,
        ath: 126080,
        athChangePercentage: -18.74544,
        athDate: "2025-10-06T18:57:42.558Z",
        atl: 67.81,
        atlChangePercentage: 150979.74167,
        atlDate: "2013-07-06T00:00:00.000Z",
        lastUpdated: "2025-11-08T06:51:20.762Z",
        sparklineIn7D: CoinModel.SparklineIn7D(
            price: [
                110124.535045069, 109931.104052825, 110017.09767501, 110159.766144421,
                109919.604079423, 110109.543119504, 110082.743738497, 109985.338507768,
                109909.423794201, 109850.436998377, 110123.151508401, 110433.817306904,
                110211.912774415, 110328.646179277, 110277.991378611, 110387.562648447,
                110015.896441541, 110026.69447299, 110066.941740518, 109932.61994702,
                109953.557982315, 109967.137028754, 110006.751618011, 110505.725059069,
                110444.548455353, 110658.135180899, 110883.209448248, 110778.323488943,
                110596.231947484, 110391.521729862, 111057.647933644, 110688.825329624,
                110481.944357511, 110372.816858633, 110211.233987441
            ]
        ),
        priceChangePercentage24HInCurrency: 0.390266369471979,
        currentHolding:0.0
    )
    
    
    
    
}

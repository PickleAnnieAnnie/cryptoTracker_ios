//
//  CoinDetailDataService.swift
//  MVVC
//
//  Created by Annie on 11/11/2025.
//

import Foundation
import Combine

class CoinDetailDataService{
    
    //@Published var coinDetail: [CoinDetailModel] = []
    @Published var coinDetail: CoinDetailModel?
    
    var coinDetailSubscription: AnyCancellable?
    let coin:CoinModel
    
    init(coin:CoinModel){
        self.coin = coin
        getCoinDetail()
    }
    
    func getCoinDetail() {
        guard let url = URL(string: "https://api.coingecko.com/api/v3/coins/\(coin.id)?localization=false&tickers=false&market_data=false&community_data=false&developer_data=false&sparkline=false")
        else { return }
        print("get detail coin")
        coinDetailSubscription = NetworkingManger.download(url: url)
            .decode(
                type: CoinDetailModel.self,
                decoder: JSONDecoder()
            )
            .sink(
                receiveCompletion: NetworkingManger.handleCompletion,
                receiveValue: { [weak self] (returnedCoinDetail) in
                    self?.coinDetail = returnedCoinDetail
                    self?.coinDetailSubscription?.cancel()
                }
            )
    }
    
}

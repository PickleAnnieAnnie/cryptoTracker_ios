//
//  MarketDataService.swift
//  MVVC
//
//  Created by Annie on 11/11/2025.
//

import Foundation
import Combine

class MarketDataService {

    @Published var marketData: MarketDataModel?
    private var marketDataSubscription: AnyCancellable?

    init() {
        getGlobalData()
    }

    func getGlobalData() {
        guard let url = URL(string: "https://api.coingecko.com/api/v3/global") else { return }

        marketDataSubscription = NetworkingManger.download(url: url)
            .decode(type: GlobalData.self, decoder: JSONDecoder())
            .sink(
                receiveCompletion: NetworkingManger.handleCompletion,
                receiveValue: { [weak self] global in
                    self?.marketData = global.data
                    self?.marketDataSubscription?.cancel()
                }
            )
    }
}

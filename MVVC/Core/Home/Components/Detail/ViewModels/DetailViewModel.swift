//
//  DetailViewModel.swift
//  MVVC
//
//  Created by Annie on 11/11/2025.
//

import Foundation
import Combine

class DetailViewModel:ObservableObject {
    
    @Published var overviewStatistic:[StatisticModel] = []
    @Published var additionalStatistic:[StatisticModel] = []
    @Published var desccription: String?=nil
    @Published var websiteURL: URL?=nil
    @Published var socialMedia: URL?=nil
    
    @Published var coin:CoinModel
    private let coinDetailService:CoinDetailDataService
    private var coinDetailCancellable = Set<AnyCancellable>()
    
    init(coin:CoinModel){
        self.coin = coin
        self.coinDetailService = CoinDetailDataService(coin:coin)
        self.addSubscribers()
    }
    
    private func addSubscribers() {
        coinDetailService.$coinDetail
            .combineLatest($coin)
            .receive(on: DispatchQueue.main)
            .map(mapCoinModelCoinDetailModel)
            .sink { [weak self] (returnedValue) in
                self?.overviewStatistic = returnedValue.overviewStatistic
                self?.additionalStatistic = returnedValue.additionalStatistic
            }
            .store(in: &coinDetailCancellable)
        
        coinDetailService.$coinDetail
            .sink { [weak self] (coinDetailModel) in
                // description.en is non-optional, coinDetailModel is optional
                self?.desccription = coinDetailModel?.readableDesciprtion
                
                // links is non-optional; homepage is [String]; take first and convert to URL
                if let homeString = coinDetailModel?.links.homepage.first,
                   let homeURL = URL(string: homeString),
                   !homeString.isEmpty {
                    self?.websiteURL = homeURL
                } else {
                    self?.websiteURL = nil
                }
                
                // subredditURL is String; convert to URL
                if let subredditString = coinDetailModel?.links.subredditURL,
                   let subredditURL = URL(string: subredditString),
                   !subredditString.isEmpty {
                    self?.socialMedia = subredditURL
                } else {
                    self?.socialMedia = nil
                }
            }
            .store(in: &coinDetailCancellable)
    }
    
    private func mapCoinModelCoinDetailModel(coinDetailModel:CoinDetailModel?, coin:CoinModel) -> (
        overviewStatistic: [StatisticModel],
        additionalStatistic: [StatisticModel]
    ){
       
            
            let overallStatistic = createOverviewStat(coinDetailModel: coinDetailModel,coin: coin)
            let additionalStatistic = createAdditionalStat(coinDetailModel: coinDetailModel)
            
            return (overviewStatistic: overallStatistic, additionalStatistic: additionalStatistic)
    }
    
    func createOverviewStat(coinDetailModel:CoinDetailModel?, coin:CoinModel) -> [StatisticModel] {
        
        // Overview stats
        let price = coin.currentPrice
        let priceChange = coin.priceChangePercentage24H
        let priceStat = StatisticModel(
            title: "Current Price",
            value: "\(price)",
            percentageChange: priceChange
        )
        
        let marketCapValue = coin.marketCap?.formattedWithAbbreviations() ?? "n/a"
        let marketCapChange24H = coin.marketCapChangePercentage24H
        let marketStat = StatisticModel(
            title: "Market Cap",
            value: marketCapValue,
            percentageChange: marketCapChange24H
        )
        
        let rank = "\(coin.marketCapRank ?? 0)"
        let rankStat = StatisticModel(
            title: "Rank",
            value: rank
        )
        
        let volumeValue = coin.totalVolume?.formattedWithAbbreviations() ?? "n/a"
        let volumeStat = StatisticModel(
            title: "Volume",
            value: volumeValue
        )
        
        let overallStatistic: [StatisticModel] = [priceStat, marketStat, rankStat, volumeStat]
        
        return overallStatistic
    }
    
    func createAdditionalStat(coinDetailModel:CoinDetailModel?) -> [StatisticModel] {
        
        let high24H = coin.high24H?.asNumberString2() ?? "n/a"
        let highStat = StatisticModel(title: "High (24h)", value: high24H)
        
        let low24H = coin.low24H?.asNumberString2() ?? "n/a"
        let lowStat = StatisticModel(title: "Low (24h)", value: low24H)
        
        let priceChange2 = coin.priceChange24H?.asNumberString2() ?? "n/a"
        let priceChangePercentage24H = coin.priceChangePercentage24H?.asNumber() ?? "0.0"
        let changeStat = StatisticModel(
            title: "Change (24h)",
            value: priceChange2 ,
            percentageChange: Double(priceChangePercentage24H)
        )
        
        let marketCapChange24HValue = coin.marketCapChange24H?.formattedWithAbbreviations() ?? "n/a"
        let marketCapChange24HPercentage24HValue = coin.marketCapChangePercentage24H?.asNumberString2() ?? "n/a"
        let marketCapChangeStat = StatisticModel(
            title: "Market Cap (24h)",
            value: marketCapChange24HValue,
            percentageChange: Double(marketCapChange24HPercentage24HValue)
        )
        
        let blockTime = coinDetailModel?.blockTimeInMinutes
        let blockTimeText = blockTime != nil ? "\(blockTime!) min" : "n/a"
        let blockTimeStat = StatisticModel(title: "Block Time", value: blockTimeText)
        
        let hashing = coinDetailModel?.hashingAlgorithm ?? "n/a"
        let hashingStat = StatisticModel(title: "Hashing", value: hashing)
        
        
        let additionalStatistic: [StatisticModel] = [highStat,lowStat,changeStat,marketCapChangeStat,blockTimeStat,hashingStat]
        
        return additionalStatistic
    }
}

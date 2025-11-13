//
//  HomeViewModel.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {
    
    @Published var allCoins: [CoinModel] = []
    @Published var profolioCoins: [CoinModel] = []
    //anything subsrcibe to this value , it's able to update the searchbarText
    @Published var searchbarText : String = ""
    
    @Published var statistics : [StatisticModel] = []
    @Published var isLoading : Bool = false
    @Published var sortOption : SortOption = .holdings
    
    private let dataService = CoinDataService()
    private var cancellables = Set<AnyCancellable>()
    private let portfolioDataService = PortfolioDataService()
    private let marketDataService = MarketDataService()
    //private let coinDetailService = CoinDetailDataService()
    
    enum SortOption{
        case rank,rankReverse,price,priceReverse,holdings,holdingsReverse
    }
    
    init(){
        addSubscribrion()
    }
    // data services publisher all coins variable
    /*
    dataService.$allCoins
        // received value
        .sink{
           [weak self](returnedCoins) in
            self?.allCoins = returnedCoins
        }
        .store(in: &cancellables)
    */
    
    func addSubscribrion(){
        //subsrcibe to all coin or searchbarText ,either one change will publish
        $searchbarText
            .combineLatest(dataService.$allCoins,$sortOption)
            .map(filterSearchTextToCoin)
            .sink{ [weak self]  (filteredCoins) in
                self?.allCoins = filteredCoins
            }
            .store(in: &cancellables)
     
        
        $allCoins.combineLatest(portfolioDataService.$savedPortfolios)
            //why
            .map(mapAllCoinsToPortfolioCoins)
            .sink{
                [weak self](result) in
                guard let self = self else {return}
                
                self.profolioCoins = self
                    .sortPortfolioCoinsIfNeeded(coins:result)
            }
            .store(in: &cancellables)
        
        marketDataService.$marketData
        .map(mapMarketData)
        .sink{
            [weak self] (returnedStats) in
            self?.statistics = returnedStats
            self?.isLoading = false
            
        }
        .store(in: &cancellables)
    }
    
    func reloadData(){
        isLoading = true
        dataService.getCoins()
        marketDataService.getGlobalData()
    }
    
    private func sortPortfolioCoinsIfNeeded(coins:[CoinModel])->[CoinModel]{
        
        switch sortOption {
            case .holdings:
                // ascending by holdings value
                return coins.sorted { $0.currentHoldingValue < $1.currentHoldingValue }
            case .holdingsReverse:
                // descending by holdings value
                return coins.sorted { $0.currentHoldingValue > $1.currentHoldingValue }
            default :
                return coins
        }
    

    }
    
 
    private func sortedCoins(allCoins: [CoinModel],sortOption:SortOption)-> [CoinModel]{
        switch sortOption {
        case .rank:
            // ascending by rank, nils last
            return allCoins.sorted { (lhs, rhs) in
                (lhs.marketCapRank ?? Int.max) < (rhs.marketCapRank ?? Int.max)
            }
        case .rankReverse:
            // descending by rank (highest rank number last), nils last
            return allCoins.sorted { (lhs, rhs) in
                (lhs.marketCapRank ?? Int.max) > (rhs.marketCapRank ?? Int.max)
            }
        case .price:
            // ascending by price
            return allCoins.sorted { $0.currentPrice < $1.currentPrice }
        case .priceReverse:
            // descending by price
            return allCoins.sorted { $0.currentPrice > $1.currentPrice }
        default :
            return allCoins
        }
    }
    
    private func filterCoins(searchText:String, allCoins: [CoinModel])->[CoinModel] {
        
        guard !searchText.isEmpty else {return allCoins}
        let lowercasedSearchText = searchText.lowercased()
        return allCoins.filter { (coin) -> Bool in
            return coin.name.lowercased().contains(lowercasedSearchText) ||
            coin.symbol.lowercased().contains(lowercasedSearchText) ||
            coin.id.lowercased().contains(lowercasedSearchText)
        }
    }
        
    private func filterSearchTextToCoin(searchText:String, allCoins: [CoinModel], sortOption:SortOption) -> [CoinModel] {
        let filtered = filterCoins(searchText: searchText, allCoins: allCoins)
        return sortedCoins(allCoins: filtered, sortOption: sortOption)
    }
        
    
    private func mapAllCoinsToPortfolioCoins(allCoins: [CoinModel] ,portfolioEntities: [PortfolioEntity] )->[CoinModel]{
            allCoins
            //return arrary of nonnil
            .compactMap{
                (coin)->CoinModel? in
                guard let entity = portfolioEntities.first(where: { $0.coinID == coin.id}) else {
                    return nil
                }
                return coin.updateHolding(amount: entity.amount)
            }
    }
    
    func updatePortfolio(coin: CoinModel, amount: Double){
        print("updatePortfolio")
        portfolioDataService.updatePortfolio(coin: coin, amount: amount)
    }
    
    func mapMarketData(marketData:MarketDataModel?)->[StatisticModel]{
        
        var stats:[StatisticModel] = []
    
        guard let data = marketData else {
            return stats
        }
        
        let marketCap = StatisticModel(
            title:"Market Cap",
            value:data.marketCap,
            percentageChange: data.marketCapChangePercentage24HUsd
        )
        
        let volume = StatisticModel(
            title:"24h Volume",
            value:data.volume
        )
        
        let price = StatisticModel(
            title:"BTC Dominance",
            value:data.btcDominance
        )
        /*
        let price2 = StatisticModel(
            title:"BTC Dominance",
            value:data.btcDominance,
        )
        
        
        let portfolioValue = profolioCoins.map({
            (coin) -> Double in
            return coin.currentHolding ?? 0
        })
         */
        let portfolioValue =
             profolioCoins
            .map({$0.currentHoldingValue})
            .reduce(0, +)
        
        print(portfolioValue)
        
        let portfolioValueStat = StatisticModel(
            title:"Portfolio Value",
            value:portfolioValue.asCurrency(),
            percentageChange: 0
        )
        
        let preValue =
            profolioCoins.map{
                (coin) -> Double in
                let currentValue = coin.currentHoldingValue
                let percentChange = (coin.priceChangePercentage24H ?? 0) / 100
                let previousValue = percentChange == -1 ? 0 : currentValue / (1+percentChange)
                print("currentValue", currentValue , "percentChange",percentChange ,"previousValue",previousValue)
                return previousValue
            }.reduce(0, +)
        
        let denominator = preValue == 0 ? 1 : preValue
        let percentageChange = ((portfolioValue - preValue) / denominator) * 100
        
        let portfolioValueChangeStat = StatisticModel(
            title:"Portfolio Value",
            value:portfolioValue.formattedWithAbbreviations(),
            percentageChange: percentageChange
        )
        
        
        //stats.append(marketCap)
        stats.append(volume)
        stats.append(price)
        stats.append(portfolioValueChangeStat)
        
        return stats
        
    }

    

}
 

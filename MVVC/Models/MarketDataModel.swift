//
//  MarketDataModel.swift
//  MVVC
//
//  Created by Annie on 11/11/2025.
//

import Foundation

/* JSON
 {
   "data": {
     "active_cryptocurrencies": 19421,
     "upcoming_icos": 0,
     "ongoing_icos": 49,
     "ended_icos": 3376,
     "markets": 1411,
     "total_market_cap": { ... },
     "total_volume": { ... },
     "market_cap_percentage": { ... },
     "market_cap_change_percentage_24h_usd": 0.644070456284052,
     "updated_at": 1762825541
   }
 }
 */

struct GlobalData: Codable {
    let data: MarketDataModel
}

struct MarketDataModel: Codable {
    let activeCryptocurrencies, upcomingIcos, ongoingIcos, endedIcos: Int
    let markets: Int
    let totalMarketCap, totalVolume, marketCapPercentage: [String: Double]
    let marketCapChangePercentage24HUsd: Double
    let updatedAt: Int

    enum CodingKeys: String, CodingKey {
        case activeCryptocurrencies = "active_cryptocurrencies"
        case upcomingIcos = "upcoming_icos"
        case ongoingIcos = "ongoing_icos"
        case endedIcos = "ended_icos"
        case markets
        case totalMarketCap = "total_market_cap"
        case totalVolume = "total_volume"
        case marketCapPercentage = "market_cap_percentage"
        case marketCapChangePercentage24HUsd = "market_cap_change_percentage_24h_usd"
        case updatedAt = "updated_at"
    }

    var marketCap: String {
        if let item = totalMarketCap["usd"] {
            return "$" + item.formattedWithAbbreviations()
        }
        return ""
    }

    var volume: String {
        if let item = totalVolume["usd"] {
            return "$" + item.formattedWithAbbreviations()
        }
        return ""
    }

    var btcDominance: String {
        if let item = marketCapPercentage["btc"] {
            return item.asNumber()
        }
        return ""
    }
}

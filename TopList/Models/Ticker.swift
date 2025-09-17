//
//  Ticker.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation

struct Ticker: Identifiable, Decodable {
    let id: String
    let symbol: String
    let name: String
    let price: Double
    let priceChange: Double
    let priceChangePercent: Double
    let imageUrl: String
    
    var isPositiveChange: Bool {
        priceChangePercent >= 0
    }
    
    enum CodingKeys: String, CodingKey {
        case coinInfo = "CoinInfo"
        case raw = "RAW"
    }
    
    enum CoinInfoKeys: String, CodingKey {
        case id = "Id"
        case name = "Name"
        case fullName = "FullName"
        case imageUrl = "ImageUrl"
    }
    
    enum RawKeys: String, CodingKey {
        case usd = "USD"
    }
    
    enum USDKeys: String, CodingKey {
        case price = "PRICE"
        case change24Hour = "CHANGE24HOUR"
        case changePct24Hour = "CHANGEPCT24HOUR"
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Decode CoinInfo
        let coinInfoContainer = try container.nestedContainer(keyedBy: CoinInfoKeys.self, forKey: .coinInfo)
        id = try coinInfoContainer.decode(String.self, forKey: .id)
        symbol = try coinInfoContainer.decode(String.self, forKey: .name)
        name = try coinInfoContainer.decode(String.self, forKey: .fullName)
        
        let imageUrlString = try coinInfoContainer.decode(String.self, forKey: .imageUrl)
        imageUrl = "https://www.cryptocompare.com\(imageUrlString)"
        
        // Decode RAW.USD
        let rawContainer = try container.nestedContainer(keyedBy: RawKeys.self, forKey: .raw)
        let usdContainer = try rawContainer.nestedContainer(keyedBy: USDKeys.self, forKey: .usd)
        price = try usdContainer.decode(Double.self, forKey: .price)
        priceChange = try usdContainer.decode(Double.self, forKey: .change24Hour)
        priceChangePercent = try usdContainer.decode(Double.self, forKey: .changePct24Hour)
    }
}

struct TickerResponse: Decodable {
    let data: [Ticker]
    
    enum CodingKeys: String, CodingKey {
        case data = "Data"
    }
}

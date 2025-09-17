//
//  APIService.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation
import Combine

class APIService {
    static let shared = APIService()
    let apiKey = "a82fa476-d490-49a6-b1b7-0132b4d880e9"
    let baseURL = "https://min-api.cryptocompare.com"
    
    func fetchToplist(limit: Int = 50) -> AnyPublisher<[Ticker], Error> {
        let url = URL(string: "\(baseURL)/data/top/totaltoptiervolfull?limit=\(limit)&tsym=USD&api_key=\(apiKey)")!
        
        var request = URLRequest(url: url)
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        return URLSession.shared.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: TickerResponse.self, decoder: JSONDecoder())
            .map { $0.data }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    func fetchNews(for symbol: String, limit: Int = 10) -> AnyPublisher<[NewsItem], Error> {
        let url = URL(string: "\(baseURL)/data/v2/news/?lang=EN&categories=\(symbol)&api_key=\(apiKey)")!
        
        var request = URLRequest(url: url)
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        return URLSession.shared.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: NewsResponse.self, decoder: JSONDecoder())
            .map { $0.data }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

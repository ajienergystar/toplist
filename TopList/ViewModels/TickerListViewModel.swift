//
//  TickerListViewModel.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation
import Combine

class TickerListViewModel: ObservableObject {
    @Published var tickers: [Ticker] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()
    private let apiService = APIService.shared
    
    func fetchTickers() {
        isLoading = true
        errorMessage = nil
        
        apiService.fetchToplist(limit: 50)
            .sink(receiveCompletion: { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            }, receiveValue: { [weak self] tickers in
                self?.tickers = tickers
            })
            .store(in: &cancellables)
    }
}

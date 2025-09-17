//
//  NewsViewModel.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation
import Combine

class NewsViewModel: ObservableObject {
    @Published var newsItems: [NewsItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()
    private let apiService = APIService.shared
    
    func fetchNews(for symbol: String) {
        isLoading = true
        errorMessage = nil
        
        apiService.fetchNews(for: symbol)
            .sink(receiveCompletion: { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            }, receiveValue: { [weak self] news in
                self?.newsItems = news
            })
            .store(in: &cancellables)
    }
}

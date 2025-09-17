//
//  TickerListView.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import SwiftUI

struct TickerListView: View {
    @StateObject private var viewModel = TickerListViewModel()
    @StateObject private var webSocketService = WebSocketService()
    @State private var showingErrorAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Loading cryptocurrencies...")
                        .scaleEffect(1.5)
                } else {
                    List(viewModel.tickers) { ticker in
                        NavigationLink(destination: NewsView(symbol: ticker.symbol)) {
                            TickerRowView(
                                ticker: ticker,
                                livePrice: webSocketService.livePrices[ticker.symbol]
                            )
                        }
                    }
                    .refreshable {
                        viewModel.fetchTickers()
                    }
                }
            }
            .navigationTitle("Cryptocurrencies")
            .alert("Error", isPresented: $showingErrorAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage ?? "Unknown error")
            }
            .onAppear {
                viewModel.fetchTickers()
                webSocketService.connect()
            }
            .onChange(of: viewModel.errorMessage) { error in
                showingErrorAlert = error != nil
            }
        }
    }
}

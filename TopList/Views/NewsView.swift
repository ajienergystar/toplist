//
//  NewsView.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import SwiftUI
import Kingfisher

struct NewsView: View {
    let symbol: String
    @StateObject private var viewModel = NewsViewModel()
    @State private var showingErrorAlert = false
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading news...")
                    .scaleEffect(1.5)
            } else {
                List(viewModel.newsItems) { item in
                    NewsRowView(newsItem: item)
                }
            }
        }
        .navigationTitle("\(symbol) News")
        .alert("Error", isPresented: $showingErrorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage ?? "Unknown error")
        }
        .onAppear {
            viewModel.fetchNews(for: symbol)
        }
        .onChange(of: viewModel.errorMessage) { error in
            showingErrorAlert = error != nil
        }
    }
}

struct NewsRowView: View {
    let newsItem: NewsItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                KFImage(URL(string: newsItem.imageUrl))
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .cornerRadius(8)
                    .clipped()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(newsItem.title)
                        .font(.headline)
                        .lineLimit(2)
                    
                    Text(newsItem.source)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Text(newsItem.body)
                .font(.body)
                .lineLimit(3)
            
            HStack {
                Text(newsItem.categories)
                    .font(.caption)
                    .foregroundColor(.blue)
                
                Spacer()
                
                Text(newsItem.publishedAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
}

//
//  TickerRowView.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import SwiftUI
import Kingfisher

struct TickerRowView: View {
    let ticker: Ticker
    let livePrice: Double?
    
    var body: some View {
        HStack(spacing: 12) {
            KFImage(URL(string: ticker.imageUrl))
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .cornerRadius(20)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(ticker.symbol)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(ticker.name)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(priceText)
                    .font(.headline)
                    .foregroundColor(priceColor)
                
                HStack(spacing: 4) {
                    Image(systemName: ticker.isPositiveChange ? "arrow.up" : "arrow.down")
                    Text(changeText)
                        .font(.subheadline)
                }
                .foregroundColor(changeColor)
            }
        }
        .padding(.vertical, 8)
    }
    
    private var priceText: String {
        if let livePrice = livePrice {
            return formatCurrency(livePrice)
        }
        return formatCurrency(ticker.price)
    }
    
    private var changeText: String {
        let change = livePrice != nil ? (livePrice! - ticker.price) + ticker.priceChange : ticker.priceChange
        let percent = ticker.priceChangePercent
        return "\(formatCurrency(change)) (\(String(format: "%.2f", percent))%)"
    }
    
    private var priceColor: Color {
        (livePrice ?? ticker.price) >= ticker.price ? .green : .red
    }
    
    private var changeColor: Color {
        ticker.priceChange >= 0 ? .green : .red
    }
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = value < 1 ? 4 : 2
        return formatter.string(from: NSNumber(value: value)) ?? "$\(String(format: "%.2f", value))"
    }
}

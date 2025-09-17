//
//  WebSocketService.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation
import Combine

class WebSocketService: ObservableObject {
    private var webSocketTask: URLSessionWebSocketTask?
    
    @Published var livePrices: [String: Double] = [:]
    
    func connect() {
        let url = URL(string: "wss://streamer.cryptocompare.com/v2?api_key=\(APIService.shared.apiKey)")!
        webSocketTask = URLSession.shared.webSocketTask(with: url)
        webSocketTask?.resume()
        receiveMessage()
        
        let subscriptionMessage = """
        {
            "action": "SubAdd",
            "subs": ["0~Coinbase~BTC~USD", "0~Coinbase~ETH~USD", "0~Coinbase~SOL~USD"]
        }
        """
        sendMessage(subscriptionMessage)
    }
    
    private func sendMessage(_ message: String) {
        webSocketTask?.send(.string(message)) { error in
            if let error = error {
                print("WebSocket send error: \(error)")
            }
        }
    }
    
    private func receiveMessage() {
        webSocketTask?.receive { [weak self] result in
            switch result {
            case .success(let message):
                switch message {
                case .string(let text):
                    self?.processMessage(text)
                default:
                    break
                }
                self?.receiveMessage()
            case .failure(let error):
                print("WebSocket error: \(error)")
            }
        }
    }
    
    private func processMessage(_ message: String) {
        guard let data = message.data(using: .utf8),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let type = json["TYPE"] as? String,
              type == "0", // Trade event
              let fromSymbol = json["FROMSYMBOL"] as? String,
              let price = json["PRICE"] as? Double else {
            return
        }
        
        DispatchQueue.main.async {
            self.livePrices[fromSymbol] = price
        }
    }
    
    func disconnect() {
        webSocketTask?.cancel(with: .normalClosure, reason: nil)
    }
}

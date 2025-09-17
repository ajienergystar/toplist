CryptoTraker 📈🔥

Welcome to CryptoTraker - your slick, modern, and powerful cryptocurrency tracking app built with SwiftUI! This app lets you stay on top of the crypto game with real-time prices, latest news, and beautiful animations.

🚀 Features

✨ Core Functionality

Top 50 Cryptocurrencies: Displayed in a buttery-smooth list with live price updates
Real-time Price Updates: WebSocket integration for instant price changes
Crypto News: Get the latest news for any cryptocurrency with a simple tap
Pull-to-Refresh: Swipe down to refresh with elegant shimmer animations
Smart Color Coding: Green for gains, red for losses - because emotions are colors 🎨
🎨 Design Excellence

Modern UI: Clean, intuitive interface that looks absolutely fire
Smooth Animations: From shimmer loading effects to price update transitions
Responsive Design: Looks amazing on all iOS devices
Dark Mode Ready: Because your eyes matter, especially during late-night trading sessions
🛠 Tech Stack

Architecture

MVVM Pattern: Keeping things clean and testable
Combine Framework: For reactive programming and data streams
SwiftUI: Because UIKit who? 😎
Networking

REST API: For fetching cryptocurrency data and news
WebSocket: For real-time price updates
Kingfisher: Smooth image loading and caching
Key Dependencies

swift
- iOS 15.0+
- Swift 5.5
- Xcode 13.0+
- Kingfisher (for image loading)
📦 Installation

Prerequisites

Xcode 13 or later
iOS 15.0+ device or simulator
CryptoCompare API key (included in code)
Steps

Clone this repository
Open CryptoApp.xcodeproj in Xcode
Build and run! (No additional setup needed - we've got you covered)
🎮 How to Use

Browse Cryptocurrencies: Scroll through the top 50 coins
See Live Prices: Watch prices update in real-time (green = 🚀, red = 😬)
Get News: Tap any coin to see relevant news articles
Stay Updated: Pull down to refresh the list with sexy shimmer effects
Feel Like a Pro: Because let's be real, you look awesome using this app
🏗 Project Structure

text
CryptoTraker/
├── Models/
│   ├── Ticker.swift          # Cryptocurrency data model
│   └── NewsItem.swift        # News article model
├── Services/
│   ├── APIService.swift      # REST API calls
│   └── WebSocketService.swift # Real-time price updates
├── ViewModels/
│   ├── TickerListViewModel.swift # Main list logic
│   └── NewsViewModel.swift   # News view logic
├── Views/
│   ├── TickerListView.swift  # Main cryptocurrency list
│   ├── TickerRowView.swift   # Individual coin row
│   ├── NewsView.swift        # News list
│   ├── NewsRowView.swift     # Individual news item
│   └── ShimmerView.swift     # Fancy loading animation
└── Utilities/
    └── Extensions.swift      # Helpful Swift extensions
🔌 APIs Used

CryptoCompare API

Toplist Endpoint: https://min-api.cryptocompare.com/data/top/totaltoptiervolfull
News Endpoint: https://min-api.cryptocompare.com/data/v2/news/
WebSocket: wss://streamer.cryptocompare.com/v2
API Key

The app includes a pre-configured API key:

swift
private let apiKey = "a82fa476-d490-49a6-b1b7-0132b4d880e9"
🧪 Testing

The app includes unit tests for:

ViewModel logic
API service mocking
Model decoding
Price change calculations
Run tests with Cmd + U in Xcode to make sure everything is working perfectly.

🚀 Performance Optimizations

Efficient List Rendering: Using SwiftUI's lazy stacks for smooth scrolling
Image Caching: Kingfisher handles image loading without killing your data plan
WebSocket Management: Proper connection lifecycle management
Memory Management: Avoiding retain cycles with [weak self] where needed
🔮 What's Next?

With more time, I'd add:

Portfolio Tracking: Track your bags (and maybe cry about them)
Price Alerts: Get notified when your favorite coin moons (or crashes)
Charts: Beautiful price charts because lines go up (sometimes)
More Exchanges: Support for multiple exchange prices
Widgets: Home screen widgets for quick price checks
iCloud Sync: Sync your portfolio across devices
📝 Notes

This app was built as a technical challenge for Mandiri Sekuritas, showcasing:

Modern SwiftUI development
Clean architecture (MVVM)
Reactive programming with Combine
Network programming (REST + WebSocket)
Attention to UI/UX details
Error handling and loading states
👨‍💻 Author

Built with ❤️ (and probably too much coffee) by [Your Name Here]

📄 License

This project is proprietary and confidential. Unauthorized copying or distribution is prohibited.

Remember: This is not financial advice. Please don't invest your life savings because a shiny app told you to. 😉

Happy coding! 🚀✨

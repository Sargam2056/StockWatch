# StockWatch

CSC 680 Final Project - iOS Stock Watchlist Application

## Project Overview

StockWatch is an iOS application that allows users to search for stocks, view stock market information, and manage a personalized watchlist. The application retrieves market data from the Finnhub API and saves the user's watchlist locally.

## Project Motivation

I chose this project because I am interested in the stock market and wanted to develop an application that combines my personal interests with the mobile application development concepts learned in CSC 680.

## Project Member

- Name: Sargam Bhatta Lama
- GitHub: Sargam2056
- Project Type: Individual

## Completed Must-Have Features

- [x] Display a personalized stock watchlist.
- [x] Search for stocks by ticker symbol.
- [x] Retrieve stock market data using an external API.
- [x] Display stock prices and percentage changes.
- [x] Provide a stock details screen with additional market information.
- [x] Allow users to add and remove stocks from their watchlist.
- [x] Save the watchlist locally using UserDefaults.
- [x] Handle loading states, invalid stock symbols, and network errors.

## Additional Features

- Manual stock price refresh.
- Color-coded positive and negative percentage changes.
- Duplicate stock prevention.
- Empty watchlist message.
- Case-insensitive stock symbol search.

## Application Screenshots

| Watchlist | Stock Search | Stock Details |
|---|---|---|
| ![Watchlist](screenshots/watchlist.png) | ![Stock Search](screenshots/search.png) | ![Stock Details](screenshots/details.png) |

## Application Wireframes

The application consists of three main screens:

1. Watchlist
2. Stock Search
3. Stock Details

[View Application Wireframes](wireframes/Wireframes.md)

## Development Estimates

| Feature | Estimated Hours |
|---|---:|
| Watchlist screen | 1.5 |
| Stock search | 2 |
| External API integration | 3 |
| Stock prices and percentage changes | 1 |
| Stock details screen | 1.5 |
| Add and remove stocks | 1.5 |
| Local data storage | 1.5 |
| Loading and error handling | 1 |
| Testing and debugging | 2 |
| Total Estimated Hours | 15 |

Since this is an individual project, I was responsible for the design, implementation, testing, and documentation of all features, with assistance from the resources acknowledged below.

## Technologies Used

- Swift
- SwiftUI
- Xcode
- URLSession
- JSONEncoder and JSONDecoder
- NavigationStack
- UserDefaults
- Finnhub REST API
- Git and GitHub

## Project Structure

| File | Purpose |
|---|---|
| Stock.swift | Stock data model |
| ContentView.swift | Main watchlist interface |
| StockSearchView.swift | Stock search and add functionality |
| StockDetailView.swift | Detailed stock market information |
| StockService.swift | API requests and JSON decoding |
| WatchlistStorage.swift | Local watchlist storage |
| APIConfig.swift | Local API key configuration |

## Installation and Setup

1. Clone this repository.
2. Open StockWatch/StockWatch.xcodeproj in Xcode.
3. Create a free account at https://finnhub.io.
4. Create a Swift file named APIConfig.swift in the application source folder.
5. Add the following code:

```swift
import Foundation

nonisolated struct APIConfig {
    static let apiKey = "YOUR_FINNHUB_API_KEY"
}
```

6. Replace the placeholder with your Finnhub API key.
7. Select an iPhone simulator and run the application.

APIConfig.swift is excluded from Git to prevent API credentials from being uploaded to the public repository.

## Testing

The application was manually tested using the iPhone 17 Pro simulator.

Testing included:

- Valid and invalid stock symbol searches.
- Empty search input.
- Adding and removing stocks.
- Duplicate stock prevention.
- Stock details and screen navigation.
- Stock price refresh.
- Watchlist persistence after restarting the application.

## Limitations and Future Improvements

Stock prices depend on Finnhub's data availability and API usage limits. Saved prices represent the last retrieved market data until the watchlist is refreshed.

Potential future improvements include:

- Historical stock price charts.
- Sorting by price or percentage change.
- Company logos.
- Recent stock market news.

## References and Acknowledgments

- CSC 680 course lectures and class code examples.
- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Finnhub API Documentation](https://finnhub.io/docs/api)
- ChatGPT was used to assist with implementation, debugging, explanations, and project documentation. The application was manually built and tested throughout development.
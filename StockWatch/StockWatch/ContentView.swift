//
//  ContentView.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/2/26.
//


import SwiftUI

struct ContentView: View {
    @State private var stocks: [Stock] = [
        Stock(symbol: "AAPL", name: "Apple Inc.",
              price: 230.50, percentChange: 1.20,
              open: 228.00, high: 232.10,
              low: 227.50, previousClose: 227.77),

        Stock(symbol: "NVDA", name: "NVIDIA Corporation",
              price: 145.30, percentChange: 2.35,
              open: 142.50, high: 146.00,
              low: 141.80, previousClose: 141.96),

        Stock(symbol: "MU", name: "Micron Technology",
              price: 115.80, percentChange: -0.85,
              open: 117.00, high: 118.20,
              low: 115.00, previousClose: 116.79),

        Stock(symbol: "SNDK", name: "SanDisk Corporation",
              price: 98.45, percentChange: 1.65,
              open: 97.00, high: 99.20,
              low: 96.50, previousClose: 96.85)
    ]

    var body: some View {
        NavigationStack {
            List {
                ForEach(stocks) { stock in
                    NavigationLink {
                        StockDetailView(stock: stock)
                    } label: {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(stock.symbol)
                                    .font(.headline)

                                Text(stock.name)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            VStack(alignment: .trailing) {
                                Text(stock.price, format: .currency(code: "USD"))
                                    .font(.headline)

                                Text(String(format: "%+.2f%%", stock.percentChange))
                                    .foregroundStyle(stock.percentChange >= 0 ? Color.green : Color.red)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
                .onDelete { offsets in
                    stocks.remove(atOffsets: offsets)
                }
            }
            .navigationTitle("StockWatch")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        StockSearchView { stock in
                            if !stocks.contains(where: { $0.symbol == stock.symbol }) {
                                stocks.append(stock)
                            }
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

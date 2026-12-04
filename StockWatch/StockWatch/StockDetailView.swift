//
//  StockDetailView.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/3/26.
//

import SwiftUI

struct StockDetailView: View {
    let stock: Stock

    var body: some View {
        VStack(spacing: 16) {
            Text(stock.symbol)
                .font(.largeTitle)
                .bold()

            Text(stock.name)
                .foregroundStyle(.secondary)

            Text(stock.price, format: .currency(code: "USD"))
                .font(.largeTitle)
                .bold()

            Text(String(format: "%+.2f%%", stock.percentChange))
                .foregroundStyle(stock.percentChange >= 0 ? Color.green : Color.red)

            Divider()

            HStack {
                Text("Open")
                Spacer()
                Text(stock.open, format: .currency(code: "USD"))
            }

            HStack {
                Text("Day High")
                Spacer()
                Text(stock.high, format: .currency(code: "USD"))
            }

            HStack {
                Text("Day Low")
                Spacer()
                Text(stock.low, format: .currency(code: "USD"))
            }

            HStack {
                Text("Previous Close")
                Spacer()
                Text(stock.previousClose, format: .currency(code: "USD"))
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Stock Details")
    }
}

#Preview {
    NavigationStack {
        StockDetailView(
            stock: Stock(
                symbol: "AAPL",
                name: "Apple Inc.",
                price: 230.50,
                percentChange: 1.20,
                open: 228.00,
                high: 232.10,
                low: 227.50,
                previousClose: 227.77
            )
        )
    }
}

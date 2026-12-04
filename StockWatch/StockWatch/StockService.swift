//
//  StockService.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/3/26.
//

import Foundation

nonisolated struct StockQuote: Codable {
    let c: Double
    let dp: Double
    let o: Double
    let h: Double
    let l: Double
    let pc: Double
}

nonisolated struct CompanyProfile: Codable {
    let name: String?
}

nonisolated struct StockService {

    func fetchStock(symbol: String,
                    completion: @escaping (Stock?) -> Void) {

        let ticker = symbol.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        var components = URLComponents(
            string: "https://finnhub.io/api/v1/quote"
        )

        components?.queryItems = [
            URLQueryItem(name: "symbol", value: ticker),
            URLQueryItem(name: "token", value: APIConfig.apiKey)
        ]

        guard !ticker.isEmpty, let url = components?.url else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            guard error == nil,
                  let response = response as? HTTPURLResponse,
                  response.statusCode == 200,
                  let data = data else {
                completion(nil)
                return
            }

            guard let quote = try? JSONDecoder().decode(
                StockQuote.self, from: data
            ), quote.c > 0 else {
                completion(nil)
                return
            }

            fetchCompanyName(symbol: ticker) { name in

                let stock = Stock(
                    symbol: ticker,
                    name: name,
                    price: quote.c,
                    percentChange: quote.dp,
                    open: quote.o,
                    high: quote.h,
                    low: quote.l,
                    previousClose: quote.pc
                )

                completion(stock)
            }

        }.resume()
    }

    private func fetchCompanyName(
        symbol: String,
        completion: @escaping (String) -> Void
    ) {

        var components = URLComponents(
            string: "https://finnhub.io/api/v1/stock/profile2"
        )

        components?.queryItems = [
            URLQueryItem(name: "symbol", value: symbol),
            URLQueryItem(name: "token", value: APIConfig.apiKey)
        ]

        guard let url = components?.url else {
            completion(symbol)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            guard error == nil,
                  let response = response as? HTTPURLResponse,
                  response.statusCode == 200,
                  let data = data,
                  let profile = try? JSONDecoder().decode(
                    CompanyProfile.self, from: data
                  ) else {
                completion(symbol)
                return
            }

            completion(profile.name ?? symbol)

        }.resume()
    }
}

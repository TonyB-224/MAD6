//
//  CurrencyConverterModel.swift
//  CurrencyConverter
//
//  Created by user942908 on 11/27/25.
//
import Foundation

struct CurrencyConverterModel {

    // Currency conversion rates 
    private let rates: [String : Double] = [
        "C1": 0.85,      // Example: USD → EUR
        "C2": 1.10,      // Example: USD → CAD
        "C3": 1.35,      // Example: USD → AUD
        "C4": 135.0      // Example: USD → JPY
    ]

    /// Converts a USD integer amount into selected currencies.
    /// - Parameters:
    ///   - usd: The input dollar amount (validated before call).
    ///   - currencies: The list of currency codes selected by the user.
    /// - Returns: Dictionary mapping currency code → converted value.
    func convert(_ usd: Int, for currencies: [String]) -> [String : Double] {
        var results: [String : Double] = [:]

        for code in currencies {
            if let rate = rates[code] {
                results[code] = Double(usd) * rate
            }
        }

        return results
    }
}


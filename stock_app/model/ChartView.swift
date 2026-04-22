//
//  ChartView.swift
//  Challenge 2 (Wed April 22)
//
//  Created by Aurora Purnawan on 22/04/26.
//

import Foundation
import Observation

@Observable
class StockViewModel {
    let csvFileName: String
    var selectedTimeframe: Timeframe = .oneMonth
    var allEntries: [Prices] = []

    let referenceDate: Date = {
        var comps = DateComponents()
        comps.year = 2024; comps.month = 12; comps.day = 3
        return Calendar.current.date(from: comps)!
    }()
    
    var filteredEntries: [Prices] {
        let start = selectedTimeframe.startDate(from: referenceDate)
        return allEntries.filter { $0.date >= start && $0.date <= referenceDate }
    }

    init(csv: String = "bbca") {
        self.csvFileName = csv
        if let rawCSV = loadCSVFile(name: csv) {
            self.allEntries = parsePrices(rawCSV)
        }
    }
}


enum Timeframe: String, CaseIterable {
    case oneMonth    = "1M"
    case threeMonths = "3M"
    case oneYear     = "1Y"
    case fiveYears   = "5Y"

    func startDate(from referenceDate: Date) -> Date {
        let cal = Calendar.current
        switch self {
        case .oneMonth:    return cal.date(byAdding: .month, value: -1, to: referenceDate)!
        case .threeMonths: return cal.date(byAdding: .month, value: -3, to: referenceDate)!
        case .oneYear:     return cal.date(byAdding: .year,  value: -1, to: referenceDate)!
        case .fiveYears:   return cal.date(byAdding: .year,  value: -5, to: referenceDate)!
        }
    }
}

enum ChartType: String, CaseIterable {
    case line        = "Line"
    case candlestick = "Candlestick"
}


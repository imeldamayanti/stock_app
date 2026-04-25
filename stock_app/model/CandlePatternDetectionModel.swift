//
//  CandlePatternDetectionModel.swift
//  stock_app
//
//  Created by Aurora Purnawan on 23/04/26.
//

import Foundation
struct CandlePattern: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let description: String
    let indices: [Int]
    let imageName: String
    
    static func detect(from prices: [Prices]) -> [CandlePattern] {
        var results: [CandlePattern] = []
        for i in 2..<prices.count {
            let c0 = prices[i]
            let c1 = prices[i - 1]
            let c2 = prices[i - 2]
            
            let allBearish = c0.close < c0.open &&
            c1.close < c1.open &&
            c2.close < c2.open
                        
            let closesStepDown = c0.close < c1.close &&
            c1.close < c2.close
            
            let opensStepDown = c0.open < c1.open &&
            c1.open < c2.open
            
//            let opensInsideBody = c1.open < c2.open &&
//            c1.open > c2.close
            
            if allBearish && closesStepDown && opensStepDown {
                results.append(CandlePattern(
                    name: "Three Black Crows",
                    type: "Bearish",
                    description: "Three consecutive long bearish candles, each opening within the previous candle's body and closing lower. Signals strong selling pressure. Usually appears after an uptrend, warning of a major reversal.",
                    indices: [i-2, i-1, i],
                    imageName: "three black crows"
                ))
            }
        }
        return results
    }
}


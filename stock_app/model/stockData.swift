//
//  stockData.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.
//

import Foundation

struct Stocks : Identifiable{
    //uniq by id for every visualization
    let id = UUID()
    let name: String
    let code: String
    let data: [Prices]
    
}

struct Prices : Identifiable{
    let id = UUID()
    let date: Date
    let close: Double
    let high: Double
    let low: Double
    let open: Double
}

//
//  File.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.
//

import Foundation


func loadCSVFile(name: String)->String?{ //parameter name, return string
    /** apple has 2 approach to open csv, with path and url
        why using url? bcs it's more safe and modern
        bundle is for open local file
        encoding .utf8 is just a format of the file (to fix it)
     **/
    guard let url = Bundle.main.url(forResource: name, withExtension: "csv") else{
            print("File not found")
            return nil
    }
    return try? String(contentsOf: url, encoding: .utf8)
}


func parsePrices(_ csvString:String)->[Prices]{
    let rows = csvString.components(separatedBy: .newlines)
    
    var result: [Prices] = []
    
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ssXXXXX"
    
    for row in rows.dropFirst(){
        if row.trimmingCharacters(in: .whitespaces).isEmpty{continue}
        
        let columns = row.components(separatedBy: ",")
        if columns.count < 6 {continue}
        
        let date = formatter.date(from: columns[0]) ?? Date()
        let close = Double(columns[2]) ?? 0
        let high = Double(columns[3]) ?? 0
        let low = Double(columns[4]) ?? 0
        let open = Double(columns[5]) ?? 0
        
        let price = Prices(
            date: date,
            close: close,
            high: high,
            low: low,
            open: open
         
        )
        result.append(price)
    }
    return result
    
}


func loadStock() ->Stocks?{
    guard let csv = loadCSVFile(name: "bbca")else{return nil}
    let prices = parsePrices(csv)
    
    return Stocks(name: "Bank Central Asia Tbk", code: "BBCA", data: prices)
}


//### Learn how show a print, using .on appear and function

import SwiftUI

struct CsvParse: View {
    
//    func test() {
//        print("halo")
//    }
    
//    let stock = loadStock() //can use this but not auto reload
    @State private var stock: Stocks?
    
    var body: some View {
        Group{
            if let stock = stock{
                List(stock.data, id: \.date){
                    item in VStack(alignment: .leading){
                        Text("Date: \(item.date.formatted())")
                        Text("Open: \(item.open)")
                    }
                }
            } else{
                Text("loading...")
            }
        }
        .onAppear{
            stock = loadStock()
        }
    
//        Text("Hello")
//            .onAppear {
                //  open terminal + canvas tp see the print
                
//                if let csv = loadCSVFile(name: "bbca"){
//                    print(csv.prefix(100))
//                }
//                print(loadStock())
//            }
    }
}

#Preview {
    CsvParse()
}

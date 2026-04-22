//
//  chartView.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.

import SwiftUI
import Charts

struct chartView: View {
    let stock: Stocks
//    @State var stock: Stocks?
    @State private var selectedChart = "Time Series"
    let chartOptions = ["Time Series", "Candle Stick"]
    
    var body: some View {
//        NavigationStack {
            VStack(spacing: 0) {

                Picker("", selection: $selectedChart) {
                    ForEach(chartOptions, id: \.self) {
                        Text($0)
                    }
                }
                .pickerStyle(.segmented)
                .padding()
                .background(Color(.systemBackground))

                Divider()

                ScrollView {
                    VStack(spacing: 0) {
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            
                            
                            Text(stock.code)
                                .font(.title)
                                .bold()

                            Text(stock.name)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.top, 10)
                        .frame(maxWidth: 375, alignment: .leading)
                        
                        
//                        if let stock = stock {
                            if selectedChart == "Time Series" {
                                timeSeriesChartView(stock: stock)
                            } else {
                                CandlestickChartView(candles: StockViewModel().filteredEntries)
                               
                            }
                            
//                        } else {
//                            Text("Loading...")
                        }
                        VStack() {
                            
                            Text("Indonesia’s largest private lender. It is widely considered the ultimate  stock for long-term stability.")
                            Text("Indonesia’s largest private lender. It is widely considered the ultimate  stock for long-term stability.")
                        }
                        
                    }
                }
            }
//            .onAppear {
//                stock = loadStock()
//            }

        
//    }
}

#Preview {
    chartView(stock: loadStock()!)
}


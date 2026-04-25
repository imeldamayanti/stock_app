//
//  chartView.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.

import SwiftUI
import Charts

struct chartView: View {
    let stock: Stocks
    @State private var selectedChart = "Time Series"
    let chartOptions = ["Time Series", "Candle Stick"]
    
    var body: some View {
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
                    
                    if selectedChart == "Time Series" {
                        timeSeriesChartView(stock: stock)
                    } else {
                        CandlestickChartView(candles: StockViewModel().filteredEntries)
                    }
                    
                    // MARK: - Description
                    VStack(alignment: .leading, spacing: 14) {
                        
                        // Lede — punchy one-liner
                        Text("Indonesia's largest private bank and one of the most consistently profitable lenders in Southeast Asia.")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        // Body — the longer story
                        Text("Backed by the Hartono family and a deep retail deposit base, BBCA has earned its reputation as the archipelago's defensive anchor — a stock long-term investors hold through cycles for its disciplined lending, sector-leading return on equity, and steady dividend rhythm.")
                            .font(.system(size: 14))
                            .foregroundStyle(.secondary)
                            .lineSpacing(3)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: 375, alignment: .leading)
                    .padding(.top, 20)
                    .padding(.horizontal, 4)
                }
            }
        }
    }
}

#Preview {
    chartView(stock: loadStock()!)
}

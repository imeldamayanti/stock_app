//
//  CandleStick Chart.swift
//  Challenge 2 (Wed April 22)
//
//  Created by Aurora Purnawan on 22/04/26.
//

import Foundation
import SwiftUI
import Charts

struct CandlestickChartView: View {

    var candles: [Prices] = []
    
    var allHighs: Double { candles.map(\.high).max() ?? 0 }
    var allLows:  Double { candles.map(\.low).min()  ?? 0 }
    var peakCandle:   Prices? { candles.max(by: { $0.high < $1.high }) }
    var troughCandle: Prices? { candles.min(by: { $0.low  < $1.low  }) }


    private var bodyWidth: MarkDimension {
        let count = candles.count
        if count <= 10 { return .fixed(10) }
        if count <= 30 { return .fixed(6) }
        if count <= 90 { return .fixed(3) }
        return .fixed(2)
    }
    private var wickWidth: MarkDimension {
        let count = candles.count
        if count <= 30 { return .fixed(2) }
        return .fixed(1)
    }

    var body: some View {
        let padding = (allHighs - allLows) * 0.15
        let yMin = allLows  - padding
        let yMax = allHighs + padding
        HStack(){
            
            Chart(candles) { item in
                let isUp  = item.close >= item.open
                let color: Color = isUp ? .green : .red
                
                BarMark(
                    x:      .value("Date", item.date),
                    yStart: .value("Low",  item.low),
                    yEnd:   .value("High", item.high),
                    width:  wickWidth
                )
                .foregroundStyle(color.opacity(0.8))
                
                BarMark(
                    x:      .value("Date", item.date),
                    yStart: .value("Open",  item.open),
                    yEnd:   .value("Close", item.close),
                    width:  bodyWidth
                )
                .foregroundStyle(color)
                
                // peak and trough label
                if let peak = peakCandle, item.id == peak.id {
                    
                    PointMark(
                        x: .value("Date", item.date),
                        y: .value("High", item.high)
                    )
                    .opacity(0)
                    .annotation(position: .top, alignment: .leading) {
                        Text(formatPrice(item.high))
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(.red)
                    }
                }
                
                if let trough = troughCandle, item.id == trough.id {
                    PointMark(
                        x: .value("Date", item.date),
                        y: .value("Low", item.low)
                    )
                    .opacity(0)
                    .annotation(position: .bottom, alignment: .leading) {
                        Text(formatPrice(item.low))
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(.red)
                    }
                }
            }
            .chartYScale(domain: yMin...yMax)
            .chartYAxis {
                AxisMarks(position: .trailing, values: .stride(by: 250)) { _ in
                    AxisGridLine()
                        .foregroundStyle(Color.gray.opacity(0.18))
                    AxisValueLabel()                       .font(.system(size: 10))
                        .foregroundStyle(Color.gray)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .weekOfYear)) { _ in
                    AxisValueLabel(format: .dateTime.day().month(.abbreviated))
                        .font(.system(size: 10))
                        .foregroundStyle(Color.gray)
                }
            }
            .chartPlotStyle { plot in
                plot.background(Color.clear)
            }
            .frame(height: 300, alignment: .leading)
        }
        .padding()

    }

    private func formatPrice(_ value: Double) -> String {
        "\(Int(value))" 
    }
}

#Preview {
    CandlestickChartView(candles: StockViewModel().filteredEntries)
        .frame(height: 300)
        .padding()
}


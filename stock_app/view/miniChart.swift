//
//  miniChart.swift
//  stock_app
//
//  Created by Imelda Damayanti on 21/04/26.
//
import SwiftUI
import Charts

struct MiniChart: View {
    let stock: Stocks  
    private var filteredData: [Prices] {
        guard
            let startDate = Calendar.current.date(from: DateComponents(year: 2024, month: 11, day: 4)),
            let endDate = Calendar.current.date(from: DateComponents(year: 2024, month: 12, day: 4))
        else {
            return []
        }

        return stock.data
            .filter { $0.date >= startDate && $0.date <= endDate }
            .sorted { $0.date < $1.date }
    }


    var body: some View {
        Chart(Array(filteredData.prefix(20).enumerated()), id: \.offset) { index, item in
            
            // 🔹 LINE (green)
            LineMark(
                x: .value("Index", index),
                y: .value("Close", item.close)
            )
            .interpolationMethod(.catmullRom)
            .foregroundStyle(Color.green.opacity(0.5))
            
            // 🔹 AREA (green gradient)
            AreaMark(
                x: .value("Index", index),
                yStart: .value("Start", filteredData.map { $0.close }.min() ?? 0),
                yEnd: .value("Close", item.close)
            )
            .interpolationMethod(.catmullRom)
            .foregroundStyle(
                LinearGradient(
                    colors: [
                        Color.green.opacity(0.4),
                        Color.green.opacity(0.1),
                        Color.clear
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
        .frame(height: 60)
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .chartYScale(domain: 9600...10500)
//        .chartXScale(
//            domain: 0...(max(filteredData.prefix(20).count - 1, 1)),
//            range: .plotDimension(padding: 0)
//        )
    }
}


#Preview {
    MiniChart(stock: loadStock()!)
}

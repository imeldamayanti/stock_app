//
//  timeSeriesChartView.swift
//  stock_app
//
//  Created by Imelda Damayanti on 21/04/26.
//

import SwiftUI
import Charts

struct timeSeriesChartView: View {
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
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

               
                Chart(Array(filteredData.enumerated()), id: \.element.id) { index, item in
                    
                    LineMark(
                        x: .value("Index", index),
                        y: .value("Close", item.close)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(Color.green)

                    AreaMark(
                        x: .value("Index", index),
                        yStart: .value("Start", 9650),
                        yEnd: .value("Close", item.close)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.green.opacity(0.4), .clear],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                }
                .frame(height: 300)
                .chartXScale(domain: 0...(filteredData.count - 1),
                             range: .plotDimension(padding: 0))
                .chartYScale(domain: 9600...10500)
                .chartXAxis(.hidden)

            }
            .padding()
        }
    }
}

#Preview {
    timeSeriesChartView(stock:loadStock()!)
}

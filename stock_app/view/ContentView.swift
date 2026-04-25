//
//  ContentView.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.

import SwiftUI
import Charts

struct NewsItem: Identifiable {
    let id = UUID()
    let title: String
    let summary: String
    let source: String
    let timeAgo: String
    let imageName: String?
}

extension NewsItem {
    static let mockNews: [NewsItem] = [
        NewsItem(
            title: "These stocks are today's movers:",
            summary: "Morgan Stanley, Bank of America, and JPMorgan lead financial sector gains amid rate cut speculation.",
            source: "Bloomberg",
            timeAgo: "2h ago",
            imageName: "first news"
        ),
        NewsItem(
            title: "Fed signals potential rate cuts ahead",
            summary: "Federal Reserve officials hint at monetary policy shifts in response to cooling inflation data.",
            source: "Reuters",
            timeAgo: "4h ago",
            imageName: "second news"
        ),
        NewsItem(
            title: "Tech giants report strong Q1 earnings",
            summary: "Apple, Microsoft, and Google parent Alphabet exceed analyst expectations in latest quarterly results.",
            source: "CNBC",
            timeAgo: "6h ago",
            imageName: "third news"
        ),
        NewsItem(
            title: "BBCA hits new all-time high",
            summary: "Bank Central Asia shares surge on robust lending growth and strong asset quality metrics.",
            source: "Kontan",
            timeAgo: "8h ago",
            imageName: "first news"
        ),
        NewsItem(
            title: "Oil prices climb amid supply concerns",
            summary: "Brent crude rises above $85 as geopolitical tensions threaten Middle East production.",
            source: "Wall Street Journal",
            timeAgo: "12h ago",
            imageName: "second news"
        ),
        NewsItem(
            title: "Crypto market sees renewed interest",
            summary: "Bitcoin breaks key resistance level as institutional investors return to digital assets.",
            source: "CoinDesk",
            timeAgo: "1d ago",
            imageName: "third news"
        )
    ]
}

struct ContentView: View {
    @State private var stock: Stocks?
    @State private var searchText = ""
    
    private let allNews = NewsItem.mockNews
    
    var filteredNews: [NewsItem] {
        guard !searchText.isEmpty else { return allNews }
        return allNews.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.summary.localizedCaseInsensitiveContains(searchText) ||
            $0.source.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var showStockCards: Bool {
        guard let stock = stock else { return false }
        if searchText.isEmpty { return true }
        return stock.code.localizedCaseInsensitiveContains(searchText) ||
               stock.name.localizedCaseInsensitiveContains(searchText)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundGradient()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        HeaderSection()
                        
                        if showStockCards, let stock = stock {
                            StockCardsRow(stock: stock)
                        }
                        
                        NewsSection(news: filteredNews, searchText: searchText)
                    }
                    .padding()
                }
            }
            .searchable(text: $searchText, prompt: "Search stocks or news")
            .onAppear { stock = loadStock() }
        }
    }
}

// MARK: - Background
struct BackgroundGradient: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color(red: 0.85, green: 0.98, blue: 0.90),
                Color(red: 0.90, green: 0.95, blue: 1.0),
                Color.white
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

// MARK: - Header
struct HeaderSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Learning Stocks")
                .font(.largeTitle)
                .bold()
            
            Text("Master the markets through our curated educational journey. Your path to financial enlightenment starts here.")
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Stock Cards Row
struct StockCardsRow: View {
    let stock: Stocks
    
    var body: some View {
        HStack(spacing: 0) {
            NavigationLink(destination: chartView(stock: loadStock()!)) {
                StockCard(stock: stock)
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            StockCard(stock: stock)
        }
    }
}

// MARK: - Stock Card
struct StockCard: View {
    let stock: Stocks
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text(stock.code)
                        .font(.headline)
                        .bold()
                    
                    Text(stock.name)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image("bca")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 32, height: 32)
                    .clipShape(Circle())
            }
            
            MiniChart(stock: stock)
        }
        .padding()
        .frame(width: 180)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.9), lineWidth: 1)
        )
        .cornerRadius(20)
    }
}

// MARK: - News Section
struct NewsSection: View {
    let news: [NewsItem]
    let searchText: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Latest News")
                .font(.title2)
                .bold()
            
            if news.isEmpty {
                EmptyNewsState(searchText: searchText)
            } else {
                ForEach(news) { item in
                    NewsRow(item: item)
                }
            }
        }
    }
}

// MARK: - News Row
struct NewsRow: View {
    let item: NewsItem
    
    var body: some View {
        HStack(spacing: 12) {
            NewsThumbnail(imageName: item.imageName)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .bold()
                    .lineLimit(2)
                
                Text(item.summary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                
                HStack(spacing: 6) {
                    Text(item.source)
                        .font(.caption2)
                        .fontWeight(.medium)
                    Text("·")
                        .foregroundStyle(.secondary)
                    Text(item.timeAgo)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 2)
            }
            Spacer()
        }
    }
}

// MARK: - News Thumbnail
struct NewsThumbnail: View {
    let imageName: String?
    
    var body: some View {
        Group {
            if let imageName = imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.4))
            }
        }
        .frame(width: 70, height: 70)
        .clipped()
        .cornerRadius(8)
    }
}

// MARK: - Empty State
struct EmptyNewsState: View {
    let searchText: String
    
    var body: some View {
        Text("No news found for \"\(searchText)\"")
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding()
    }
}

#Preview {
    ContentView()
}

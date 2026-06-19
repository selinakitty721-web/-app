//
//  RestaurantDetailView.swift
//  期末app
//
//  Created by Selina on 2026/6/19.
//

import SwiftUI

struct RestaurantDetailView: View {
    let restaurant: Restaurant
    @State private var userRating: Int = 0
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 頂部視覺區塊
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(restaurant.category.color.opacity(0.3))
                        .frame(height: 180)
                    Text(restaurant.category.rawValue.suffix(2))
                        .font(.system(size: 80))
                }
                
                // 標題與標籤
                HStack {
                    Text(restaurant.name).font(.largeTitle).bold()
                    Spacer()
                    if restaurant.hasStudentDiscount {
                        Text("學生優惠 🎓")
                            .font(.caption).padding(6)
                            .background(Color.green.opacity(0.2)).foregroundColor(.green).cornerRadius(8)
                    }
                }
                
                // 詳細規格方塊
                VStack(spacing: 12) {
                    DetailRow(title: "💰 價位區間", value: restaurant.priceRange)
                    DetailRow(title: "⏰ 營業時間", value: restaurant.businessHours)
                    DetailRow(title: "🔥 翻桌率", value: restaurant.turnoverRate)
                    DetailRow(title: "⏳ 上菜等候", value: "\(restaurant.waitTime) 分鐘")
                    DetailRow(title: "✨ 整潔度", value: "\(restaurant.cleanliness) / 10")
                    DetailRow(title: "📈 CP 值", value: "\(restaurant.cpValue) / 10")
                }
                .padding().background(Color(.systemGray6)).cornerRadius(15)
                
                // 必點美食
                VStack(alignment: .leading) {
                    Text("🌟 必點推薦").font(.headline)
                    Text(restaurant.mustOrder)
                        .padding().frame(maxWidth: .infinity, alignment: .leading)
                        .background(restaurant.category.color.opacity(0.1)).cornerRadius(10)
                }
                
                // 自己評分互動區
                VStack {
                    Text("這間你評幾分？").font(.headline)
                    HStack {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= userRating ? "star.fill" : "star")
                                .foregroundColor(.yellow).font(.title)
                                .onTapGesture { withAnimation(.spring(response: 0.3, dampingFraction: 0.6, blendDuration: 0.2)) { userRating = star } }
                        }
                    }
                    Text(userRating > 0 ? "謝謝評價！" : "點擊星星來評分").font(.caption).foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity).padding().background(Color.white).shadow(radius: 2)
            }
            .padding()
        }
        .navigationTitle(restaurant.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 輔助排版用的小元件
struct DetailRow: View {
    var title: String
    var value: String
    var body: some View {
        HStack {
            Text(title).foregroundColor(.secondary)
            Spacer()
            Text(value).bold()
        }
    }
}


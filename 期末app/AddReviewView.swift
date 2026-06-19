//
//  AddReviewView.swift
//  期末app
//
//  Created by Selina on 2026/6/19.
//
import SwiftUI
import NaturalLanguage

struct AddReviewView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var reviewText: String = ""
    @State private var cpRating: Double = 5.0
    @State private var visitDate: Date = Date()
    @State private var waitTimeOption: Int = 1
    @State private var hasDiscount: Bool = false
    @State private var sentimentResult: String = ""
    
    let waitTimes = ["5分鐘內", "10-20分鐘", "半小時以上"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("用餐體驗")) {
                    DatePicker("用餐日期", selection: $visitDate, displayedComponents: .date)
                    Toggle("是否有使用學生優惠？", isOn: $hasDiscount)
                    Picker("上菜等候時間", selection: $waitTimeOption) {
                        ForEach(0..<waitTimes.count, id: \.self) { index in
                            Text(waitTimes[index]).tag(index)
                        }
                    }
                }
                
                Section(header: Text("CP 值評分: \(Int(cpRating)) / 10")) {
                    Slider(value: $cpRating, in: 1...10, step: 1)
                }
                
                Section(header: Text("留言評論 (AI 即時語意分析)")) {
                    TextField("寫下你的心得...", text: $reviewText)
                        .onChange(of: reviewText) { _ in analyzeSentiment() }
                    
                    if !sentimentResult.isEmpty {
                        Text(sentimentResult).font(.caption)
                            .foregroundColor(sentimentResult.contains("😍") ? .green : .red)
                    }
                }
            }
            .navigationTitle("新增評價")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) { Button("取消") { dismiss() } }
                ToolbarItem(placement: .navigationBarTrailing) { Button("送出") { dismiss() } }
            }
        }
    }
    
    private func analyzeSentiment() {
        let tagger = NLTagger(tagSchemes: [.sentimentScore])
        tagger.string = reviewText
        let (sentiment, _) = tagger.tag(at: reviewText.startIndex, unit: .paragraph, scheme: .sentimentScore)
        
        if let scoreStr = sentiment?.rawValue, let score = Double(scoreStr) {
            if score > 0.5 { sentimentResult = "AI: 看起來是非常滿意的體驗！😍" }
            else if score < -0.3 { sentimentResult = "AI: 似乎有待加強 🥲" }
            else { sentimentResult = "AI: 中規中矩的評價 😐" }
        } else { sentimentResult = "" }
    }
}

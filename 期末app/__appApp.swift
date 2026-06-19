//
//  __appApp.swift
//  期末app
//
//  Created by Selina on 2026/6/19.
//

import SwiftUI
import ConfettiSwiftUI

@main
struct __appApp: App { // 這裡的 NTUEatsApp 請換成你這個檔案原本的結構名稱！
    @AppStorage("isNewUser") var isNewUser: Bool = true
    @AppStorage("voucherBalance") var voucherBalance: Int = 0
    
    @State private var showVoucherAlert = false
    @State private var confettiCounter = 0
    
    var body: some Scene {
        WindowGroup {
            MainTabView() // 指定 MainTabView 為首頁
                .onAppear {
                    if isNewUser {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            showVoucherAlert = true
                        }
                    }
                }
                .alert("註冊成功！", isPresented: $showVoucherAlert) {
                    Button("領取 150 元抵用券！") {
                        voucherBalance += 150
                        isNewUser = false
                        confettiCounter += 1
                    }
                } message: {
                    Text("歡迎加入臺大美食地圖，送你一張不限金額的150元抵用券！")
                }
                .confettiCannon(trigger: $confettiCounter, num: 60, colors: [.red, .orange, .yellow], repetitions: 1, repetitionInterval: 0.0)
        }
    }
}

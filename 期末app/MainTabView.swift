import SwiftUI
import MapKit // 新增：地圖核心套件

// 底部切換標籤的主視圖
struct MainTabView: View {
    var body: some View {
        TabView {
            MapHomeView()
                .tabItem { Label("美食地圖", systemImage: "map.fill") }
            RankView()
                .tabItem { Label("排行榜", systemImage: "crown.fill") }
        }
    }
}

// 🗺️ 全新的地圖首頁
struct MapHomeView: View {
    @State private var selectedCategory: RestaurantCategory? = nil
    @State private var selectedRestaurant: Restaurant? = nil // 記錄目前點擊的餐廳
    @State private var showReviewSheet = false
    
    // 設定地圖初始視角為「台大公館周邊」
    @State private var cameraPosition: MapCameraPosition = .region(MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 25.0160, longitude: 121.5330),
        span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)
    ))
    
    var filteredRestaurants: [Restaurant] {
        if let category = selectedCategory {
            return sampleRestaurants.filter { $0.category == category }
        }
        return sampleRestaurants
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                // 1. 滿版互動地圖
                Map(position: $cameraPosition) {
                    ForEach(filteredRestaurants) { restaurant in
                        // 使用 Emoji 作為地圖上的圖釘
                        Annotation(restaurant.name, coordinate: restaurant.coordinate) {
                            Text(restaurant.category.rawValue.suffix(2))
                                .font(.system(size: 30))
                                .padding(5)
                                .background(restaurant.category.color.opacity(0.8))
                                .clipShape(Circle())
                                .shadow(radius: 3)
                                .scaleEffect(selectedRestaurant?.id == restaurant.id ? 1.3 : 1.0)
                                .animation(.spring(response: 0.3, dampingFraction: 0.5), value: selectedRestaurant?.id)
                                .onTapGesture {
                                    selectedRestaurant = restaurant
                                }
                        }
                    }
                }
                .ignoresSafeArea(edges: .bottom) // 讓地圖延伸到底部
                
                // 2. 頂部懸浮的分類選單
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Button("全部") {
                            withAnimation { selectedCategory = nil; selectedRestaurant = nil }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(selectedCategory == nil ? .black : .white)
                        .foregroundColor(selectedCategory == nil ? .white : .black)
                        .shadow(radius: 2)
                        
                        ForEach(RestaurantCategory.allCases, id: \.self) { cat in
                            Button(cat.rawValue) {
                                withAnimation { selectedCategory = cat; selectedRestaurant = nil }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(cat.color)
                            .opacity(selectedCategory == cat ? 1 : 0.8)
                            .shadow(radius: 2)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("臺大美食探索")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Button(action: { showReviewSheet = true }) { Image(systemName: "plus.circle.fill").font(.title3) }
            }
            // 點擊新增評價表單
            .sheet(isPresented: $showReviewSheet) { AddReviewView() }
            // 點擊地圖圖釘後，滑出該餐廳的詳細介紹頁
            .sheet(item: $selectedRestaurant) { restaurant in
                // 使用 presentationDetents 讓它像一個半身卡片一樣滑出
                NavigationStack {
                    RestaurantDetailView(restaurant: restaurant)
                }
                .presentationDetents([.medium, .large]) // 允許卡片半開或全開
            }
        }
    }
}

// 🏆 原本的排行榜頁面保持不變
struct RankView: View {
    let rankedList = sampleRestaurants.sorted(by: { $0.rating > $1.rating })
    
    var body: some View {
        NavigationStack {
            List(0..<rankedList.count, id: \.self) { index in
                HStack(spacing: 15) {
                    Text("\(index + 1)")
                        .font(.title2).bold()
                        .foregroundColor(index < 3 ? .orange : .gray).frame(width: 30)
                    
                    VStack(alignment: .leading) {
                        Text(rankedList[index].name).font(.headline)
                        Text(rankedList[index].category.rawValue).font(.caption)
                    }
                    Spacer()
                    Text("⭐️ \(String(format: "%.1f", rankedList[index].rating))").bold()
                }
                .padding(.vertical, 5)
            }
            .navigationTitle("每月票選排行 🏆")
        }
    }
}


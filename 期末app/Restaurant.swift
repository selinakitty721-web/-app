import Foundation
import SwiftUI
import CoreLocation // 新增：用來處理 GPS 座標

enum RestaurantCategory: String, CaseIterable {
    case taiwanese = "台式 🇹🇼"
    case japanese = "日式 🇯🇵"
    case korean = "韓式 🇰🇷"
    case chinese = "中式 🥟"
    case cantonese = "港粵 🇭🇰"
    case southeastAsian = "南洋 🌴"
    case thai = "泰式 🇹🇭"
    
    var color: Color {
        switch self {
        case .taiwanese: return .orange
        case .japanese: return .red
        case .korean: return .pink
        case .chinese: return .yellow
        case .cantonese: return .purple
        case .southeastAsian: return .green
        case .thai: return .cyan
        }
    }
}

struct Restaurant: Identifiable {
    let id = UUID()
    var name: String
    var category: RestaurantCategory
    var coordinate: CLLocationCoordinate2D // 新增：經緯度座標
    var rating: Double
    var hasStudentDiscount: Bool
    var priceRange: String
    var businessHours: String
    var menu: [String]
    var cpValue: Int
    var cleanliness: Int
    var turnoverRate: String
    var waitTime: Int
    var mustOrder: String
    var imageName: String
}

// 台大周邊精選地標資料 (附真實大約座標)
// 台大周邊 40 間精選地標資料 (附真實大約座標)
let sampleRestaurants = [
    // 🇹🇼 台式 (10間)
    Restaurant(name: "水源阿姨熱炒", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0142, longitude: 121.5365), rating: 4.8, hasStudentDiscount: false, priceRange: "$90-150", businessHours: "11:00-14:00, 17:00-20:00", menu: ["非籠飼雞蛋包飯", "蔥爆牛肉"], cpValue: 10, cleanliness: 6, turnoverRate: "快", waitTime: 10, mustOrder: "非籠飼雞蛋包飯 (響應動保大推！友善動物又好吃)", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "藍家割包", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0157, longitude: 121.5323), rating: 4.5, hasStudentDiscount: false, priceRange: "$60-150", businessHours: "11:00-23:00", menu: ["綜合割包", "四神湯"], cpValue: 8, cleanliness: 7, turnoverRate: "快", waitTime: 5, mustOrder: "半瘦半肉割包 + 四神湯", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "李記正客家魷魚羹", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0154, longitude: 121.5315), rating: 4.2, hasStudentDiscount: false, priceRange: "$60-100", businessHours: "06:30-19:30", menu: ["生魷魚羹", "滷肉飯"], cpValue: 9, cleanliness: 6, turnoverRate: "快", waitTime: 5, mustOrder: "綜合羹麵", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "祥記炒飯", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0144, longitude: 121.5362), rating: 4.7, hasStudentDiscount: false, priceRange: "$100-150", businessHours: "11:00-15:00, 17:00-20:00", menu: ["廣州炒飯", "燴飯"], cpValue: 9, cleanliness: 5, turnoverRate: "快", waitTime: 10, mustOrder: "廣州炒飯 (份量超大，學生救星)", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "龍哥無骨雞腿排", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0150, longitude: 121.5320), rating: 4.6, hasStudentDiscount: true, priceRange: "$80-120", businessHours: "17:00-23:00", menu: ["無骨雞腿排", "越式酸甜醬"], cpValue: 8, cleanliness: 6, turnoverRate: "快", waitTime: 10, mustOrder: "生菜加量配越式酸甜雞腿排", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "臺一牛奶大王", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0178, longitude: 121.5338), rating: 4.4, hasStudentDiscount: false, priceRange: "$60-120", businessHours: "11:00-23:30", menu: ["紅豆湯圓", "芒果冰"], cpValue: 7, cleanliness: 7, turnoverRate: "快", waitTime: 5, mustOrder: "紅豆湯圓 (冬天必吃，出國交換前必排的回憶)", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "兄弟蚵仔麵線", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0161, longitude: 121.5328), rating: 4.3, hasStudentDiscount: false, priceRange: "$50-80", businessHours: "11:00-20:00", menu: ["綜合麵線", "大腸麵線"], cpValue: 9, cleanliness: 6, turnoverRate: "快", waitTime: 5, mustOrder: "大腸麵線加辣", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "師園鹽酥雞", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0232, longitude: 121.5284), rating: 4.8, hasStudentDiscount: true, priceRange: "$100-200", businessHours: "12:00-00:00", menu: ["蒜味鹽酥雞", "雞蛋豆腐"], cpValue: 8, cleanliness: 7, turnoverRate: "中", waitTime: 15, mustOrder: "蒜味鹽酥雞配九層塔", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "墾丁蛋蛋ㄉㄨㄞ奶", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0152, longitude: 121.5322), rating: 4.5, hasStudentDiscount: false, priceRange: "$50-70", businessHours: "11:30-22:30", menu: ["黑糖珍珠鮮奶", "綠豆沙牛奶"], cpValue: 8, cleanliness: 7, turnoverRate: "快", waitTime: 5, mustOrder: "招牌黑糖珍珠鮮奶", imageName: "fork.knife.circle.fill"),
    Restaurant(name: "盛記白菜滷", category: .taiwanese, coordinate: CLLocationCoordinate2D(latitude: 25.0148, longitude: 121.5333), rating: 4.1, hasStudentDiscount: false, priceRange: "$60-120", businessHours: "11:30-20:30", menu: ["白菜滷", "魯肉飯"], cpValue: 9, cleanliness: 6, turnoverRate: "快", waitTime: 5, mustOrder: "古早味白菜滷", imageName: "fork.knife.circle.fill"),

    // 🇯🇵 日式 (7間)
    Restaurant(name: "隱家拉麵 公館店", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0146, longitude: 121.5325), rating: 4.6, hasStudentDiscount: false, priceRange: "$200-300", businessHours: "11:30-14:00, 16:30-22:00", menu: ["豚骨醬油拉麵", "豪華叉燒拼盤"], cpValue: 8, cleanliness: 9, turnoverRate: "中", waitTime: 15, mustOrder: "黃金雞湯拉麵", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "吉伊麵屋", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0162, longitude: 121.5330), rating: 4.9, hasStudentDiscount: true, priceRange: "$180-280", businessHours: "12:00-20:00", menu: ["烏薩奇極辛拉麵", "小桃鼠起司可樂餅"], cpValue: 9, cleanliness: 10, turnoverRate: "慢", waitTime: 20, mustOrder: "烏薩奇極辛拉麵 (吃完會想大叫呀哈)", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "大盛豬排專門店", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0165, longitude: 121.5332), rating: 4.4, hasStudentDiscount: true, priceRange: "$180-250", businessHours: "11:30-14:30, 17:00-20:30", menu: ["厚切里肌豬排", "起司豬排"], cpValue: 9, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "大盛厚切豬排定食", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "極匠拉麵", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0138, longitude: 121.5321), rating: 4.5, hasStudentDiscount: false, priceRange: "$220-300", businessHours: "11:30-14:00, 17:00-21:00", menu: ["濃湯豚骨", "叉燒飯"], cpValue: 7, cleanliness: 8, turnoverRate: "慢", waitTime: 25, mustOrder: "特濃東京豚骨拉麵", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "靜壽司", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0155, longitude: 121.5310), rating: 4.7, hasStudentDiscount: false, priceRange: "$300-500", businessHours: "11:30-14:00, 17:30-21:00", menu: ["特上握壽司", "鮭魚親子丼"], cpValue: 8, cleanliness: 9, turnoverRate: "慢", waitTime: 20, mustOrder: "炙燒鮭魚腹握壽司 (店內光線很美，帶富士相機隨手拍都好看)", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "墨洋拉麵", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0141, longitude: 121.5338), rating: 4.5, hasStudentDiscount: false, priceRange: "$200-280", businessHours: "11:30-14:00, 17:00-21:00", menu: ["貝出汁拉麵", "炙燒干貝拉麵"], cpValue: 8, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "極上貝出汁醬油拉麵", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "山嵐拉麵", category: .japanese, coordinate: CLLocationCoordinate2D(latitude: 25.0180, longitude: 121.5320), rating: 4.3, hasStudentDiscount: false, priceRange: "$230-300", businessHours: "11:30-14:30, 17:30-21:00", menu: ["白湯拉麵", "海湯拉麵"], cpValue: 7, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "招牌白湯背脂拉麵", imageName: "takeoutbag.and.cup.and.straw.fill"),

    // 🇭🇰 港粵 (5間)
    Restaurant(name: "茗香園冰室", category: .cantonese, coordinate: CLLocationCoordinate2D(latitude: 25.0150, longitude: 121.5328), rating: 4.1, hasStudentDiscount: false, priceRange: "$150-300", businessHours: "11:30-21:30", menu: ["滑蛋蝦仁飯", "法蘭西多士"], cpValue: 7, cleanliness: 8, turnoverRate: "快", waitTime: 15, mustOrder: "邪惡三眼仔沙茶牛肉飯 (選用優質雞蛋)", imageName: "leaf.circle.fill"),
    Restaurant(name: "何太食堂", category: .cantonese, coordinate: CLLocationCoordinate2D(latitude: 25.0201, longitude: 121.5342), rating: 4.3, hasStudentDiscount: true, priceRange: "$100-150", businessHours: "11:00-14:00, 17:00-20:00", menu: ["叉燒燒肉雙拼", "蔥油雞飯"], cpValue: 9, cleanliness: 7, turnoverRate: "快", waitTime: 10, mustOrder: "黯然銷魂叉燒飯", imageName: "leaf.circle.fill"),
    Restaurant(name: "鳳城燒臘", category: .cantonese, coordinate: CLLocationCoordinate2D(latitude: 25.0182, longitude: 121.5335), rating: 4.4, hasStudentDiscount: false, priceRange: "$100-150", businessHours: "11:00-20:30", menu: ["三寶飯", "廣州炒麵"], cpValue: 8, cleanliness: 6, turnoverRate: "快", waitTime: 10, mustOrder: "招牌三寶飯淋滿醬汁", imageName: "leaf.circle.fill"),
    Restaurant(name: "好好味冰火菠蘿油", category: .cantonese, coordinate: CLLocationCoordinate2D(latitude: 25.0245, longitude: 121.5290), rating: 4.6, hasStudentDiscount: false, priceRange: "$50-80", businessHours: "12:00-21:00", menu: ["冰火菠蘿油", "絲襪奶茶"], cpValue: 9, cleanliness: 7, turnoverRate: "快", waitTime: 5, mustOrder: "現烤冰火菠蘿油", imageName: "leaf.circle.fill"),
    Restaurant(name: "香港佬茶餐廳", category: .cantonese, coordinate: CLLocationCoordinate2D(latitude: 25.0145, longitude: 121.5318), rating: 4.0, hasStudentDiscount: true, priceRange: "$120-200", businessHours: "11:30-21:00", menu: ["乾炒牛河", "凍檸茶"], cpValue: 8, cleanliness: 7, turnoverRate: "中", waitTime: 15, mustOrder: "港式乾炒牛河", imageName: "leaf.circle.fill"),

    // 🇰🇷 韓式 (5間)
    Restaurant(name: "小飯館兒", category: .korean, coordinate: CLLocationCoordinate2D(latitude: 25.0158, longitude: 121.5312), rating: 4.5, hasStudentDiscount: true, priceRange: "$150-250", businessHours: "11:00-15:00, 16:30-22:30", menu: ["春川炒辣雞", "海鮮煎餅"], cpValue: 9, cleanliness: 7, turnoverRate: "中", waitTime: 20, mustOrder: "春川炒辣雞 (白飯小菜吃到飽)", imageName: "flame.circle.fill"),
    Restaurant(name: "首爾之星", category: .korean, coordinate: CLLocationCoordinate2D(latitude: 25.0160, longitude: 121.5345), rating: 4.2, hasStudentDiscount: false, priceRange: "$200-350", businessHours: "11:30-15:00, 17:00-21:30", menu: ["部隊鍋", "韓式炸雞"], cpValue: 8, cleanliness: 8, turnoverRate: "慢", waitTime: 25, mustOrder: "半半炸雞", imageName: "flame.circle.fill"),
    Restaurant(name: "韓天閣", category: .korean, coordinate: CLLocationCoordinate2D(latitude: 25.0151, longitude: 121.5332), rating: 4.3, hasStudentDiscount: true, priceRange: "$150-250", businessHours: "11:30-14:30, 17:00-21:30", menu: ["烤肉飯", "石鍋拌飯"], cpValue: 8, cleanliness: 7, turnoverRate: "中", waitTime: 15, mustOrder: "豬肉石鍋拌飯", imageName: "flame.circle.fill"),
    Restaurant(name: "韓庭州", category: .korean, coordinate: CLLocationCoordinate2D(latitude: 25.0205, longitude: 121.5338), rating: 4.4, hasStudentDiscount: false, priceRange: "$180-280", businessHours: "11:30-14:30, 17:00-21:00", menu: ["辣炒年糕", "人蔘雞湯"], cpValue: 8, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "起司辣炒年糕", imageName: "flame.circle.fill"),
    Restaurant(name: "大韓門", category: .korean, coordinate: CLLocationCoordinate2D(latitude: 25.0172, longitude: 121.5305), rating: 4.1, hasStudentDiscount: false, priceRange: "$200-400", businessHours: "11:30-14:00, 17:00-21:00", menu: ["銅盤烤肉", "泡菜鍋"], cpValue: 7, cleanliness: 7, turnoverRate: "中", waitTime: 15, mustOrder: "雙人銅盤烤肉套餐", imageName: "flame.circle.fill"),

    // 🌴 南洋 (4間)
    Restaurant(name: "池先生 Kopitiam", category: .southeastAsian, coordinate: CLLocationCoordinate2D(latitude: 25.0175, longitude: 121.5318), rating: 4.7, hasStudentDiscount: true, priceRange: "$180-280", businessHours: "11:30-15:30, 17:00-20:45", menu: ["椰漿飯", "咖哩叻沙"], cpValue: 8, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "池先生椰漿飯配紅咖哩雞", imageName: "globe.asia.australia.fill"),
    Restaurant(name: "印尼小吃店", category: .southeastAsian, coordinate: CLLocationCoordinate2D(latitude: 25.0140, longitude: 121.5350), rating: 4.6, hasStudentDiscount: false, priceRange: "$100-150", businessHours: "11:00-20:00", menu: ["巴東牛肉飯", "印尼炒麵"], cpValue: 10, cleanliness: 6, turnoverRate: "快", waitTime: 10, mustOrder: "正宗印尼炒麵加煎蛋", imageName: "globe.asia.australia.fill"),
    Restaurant(name: "翠薪越南餐廳", category: .southeastAsian, coordinate: CLLocationCoordinate2D(latitude: 25.0158, longitude: 121.5326), rating: 4.5, hasStudentDiscount: false, priceRange: "$150-250", businessHours: "11:20-14:30, 17:20-21:00", menu: ["生牛肉河粉", "炸春捲"], cpValue: 8, cleanliness: 8, turnoverRate: "中", waitTime: 10, mustOrder: "火車頭生牛肉河粉", imageName: "globe.asia.australia.fill"),
    Restaurant(name: "誠記越南麵食館", category: .southeastAsian, coordinate: CLLocationCoordinate2D(latitude: 25.0238, longitude: 121.5295), rating: 4.3, hasStudentDiscount: false, priceRange: "$120-200", businessHours: "11:00-22:00", menu: ["咖哩雞腿河粉", "涼拌木瓜絲"], cpValue: 8, cleanliness: 7, turnoverRate: "快", waitTime: 10, mustOrder: "咖哩雞腿河粉", imageName: "globe.asia.australia.fill"),

    // 🇹🇭 泰式 (5間)
    Restaurant(name: "泰街頭", category: .thai, coordinate: CLLocationCoordinate2D(latitude: 25.0185, longitude: 121.5330), rating: 4.4, hasStudentDiscount: false, priceRange: "$150-250", businessHours: "11:30-14:30, 17:00-21:00", menu: ["冬蔭烤雞腿河粉", "泰式奶茶"], cpValue: 9, cleanliness: 7, turnoverRate: "快", waitTime: 10, mustOrder: "冬蔭烤雞腿湯河粉", imageName: "sparkles.circle.fill"),
    Restaurant(name: "母女的店", category: .thai, coordinate: CLLocationCoordinate2D(latitude: 25.0168, longitude: 121.5348), rating: 4.3, hasStudentDiscount: true, priceRange: "$120-180", businessHours: "11:30-14:00, 17:00-20:30", menu: ["打拋豬肉飯", "綠咖哩雞"], cpValue: 9, cleanliness: 8, turnoverRate: "快", waitTime: 10, mustOrder: "泰式綠咖哩雞肉飯", imageName: "sparkles.circle.fill"),
    Restaurant(name: "雲泰小館", category: .thai, coordinate: CLLocationCoordinate2D(latitude: 25.0152, longitude: 121.5338), rating: 4.2, hasStudentDiscount: true, priceRange: "$100-150", businessHours: "11:30-14:00, 17:00-20:30", menu: ["椒麻雞飯", "大薄片"], cpValue: 9, cleanliness: 6, turnoverRate: "中", waitTime: 15, mustOrder: "招牌椒麻雞飯", imageName: "sparkles.circle.fill"),
    Restaurant(name: "滇味小館", category: .thai, coordinate: CLLocationCoordinate2D(latitude: 25.0202, longitude: 121.5325), rating: 4.4, hasStudentDiscount: false, priceRange: "$150-220", businessHours: "11:30-14:00, 17:00-21:00", menu: ["雲南米線", "檸檬魚"], cpValue: 8, cleanliness: 7, turnoverRate: "中", waitTime: 15, mustOrder: "酸辣涼拌米線", imageName: "sparkles.circle.fill"),
    Restaurant(name: "泰正點", category: .thai, coordinate: CLLocationCoordinate2D(latitude: 25.0149, longitude: 121.5342), rating: 4.1, hasStudentDiscount: false, priceRange: "$200-400", businessHours: "11:30-14:30, 17:30-21:30", menu: ["月亮蝦餅", "蝦醬空心菜"], cpValue: 7, cleanliness: 8, turnoverRate: "慢", waitTime: 20, mustOrder: "超厚實月亮蝦餅", imageName: "sparkles.circle.fill"),

    // 🥟 中式 (4間)
    Restaurant(name: "八方雲集 公館店", category: .chinese, coordinate: CLLocationCoordinate2D(latitude: 25.0145, longitude: 121.5335), rating: 4.0, hasStudentDiscount: false, priceRange: "$60-100", businessHours: "10:30-22:30", menu: ["招牌鍋貼", "玉米濃湯"], cpValue: 9, cleanliness: 8, turnoverRate: "快", waitTime: 5, mustOrder: "辣味鍋貼", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "四海豆漿大王", category: .chinese, coordinate: CLLocationCoordinate2D(latitude: 25.0135, longitude: 121.5370), rating: 4.1, hasStudentDiscount: false, priceRange: "$30-80", businessHours: "18:00-11:00", menu: ["小籠包", "鹹豆漿", "燒餅油條"], cpValue: 10, cleanliness: 6, turnoverRate: "快", waitTime: 5, mustOrder: "宵夜必吃鹹豆漿加蛋", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "賢夫美食", category: .chinese, coordinate: CLLocationCoordinate2D(latitude: 25.0143, longitude: 121.5360), rating: 4.6, hasStudentDiscount: false, priceRange: "$100-200", businessHours: "10:00-18:00", menu: ["紫米芋頭", "鮮肉粽"], cpValue: 8, cleanliness: 7, turnoverRate: "快", waitTime: 5, mustOrder: "紫米芋頭 (水源市場必買伴手禮)", imageName: "takeoutbag.and.cup.and.straw.fill"),
    Restaurant(name: "蘇杭點心店", category: .chinese, coordinate: CLLocationCoordinate2D(latitude: 25.0250, longitude: 121.5280), rating: 4.5, hasStudentDiscount: false, priceRange: "$150-300", businessHours: "11:00-20:30", menu: ["小籠湯包", "油豆腐細粉"], cpValue: 7, cleanliness: 8, turnoverRate: "中", waitTime: 15, mustOrder: "爆汁絲瓜蝦仁湯包", imageName: "takeoutbag.and.cup.and.straw.fill")
]

import Foundation

struct BillRecord: Identifiable {
    let id = UUID()
    let icon: String
    let category: String
    let amount: Double
    let time: String
    let merchant: String
    let notes: String
    let items: [BillItem]
    let receiptImageUrl: String
}

struct BillItem: Identifiable {
    let id = UUID()
    let name: String
    let quantity: String
    let icon: String
}

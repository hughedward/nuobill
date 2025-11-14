import SwiftUI

struct AllBillsView: View {
    @State private var searchText = ""

    // Dummy data for the list
    let billSections = [
        BillSection(date: "今天", bills: [
            Bill(icon: "cup.and.saucer.fill", category: "餐饮 - 星巴克咖啡", time: "下午 02:30", amount: -32.00),
            Bill(icon: "tram.fill", category: "交通 - 地铁", time: "上午 08:15", amount: -4.00)
        ]),
        BillSection(date: "昨天", bills: [
            Bill(icon: "bag.fill", category: "购物 - 优衣库", time: "支付宝", amount: -299.00),
            Bill(icon: "building.columns.fill", category: "收入 - 工资", time: "招商银行", amount: 12000.00, isIncome: true)
        ])
    ]

    var body: some View {
        NavigationView {
            VStack {
                // Search and Filter Bar
                VStack {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.textSecondary)
                        TextField("搜索备注、商家或分类", text: $searchText)
                    }
                    .padding()
                    .background(Color.primaryLightBlue)
                    .cornerRadius(12)
                    .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            FilterButton(label: "本月")
                            FilterButton(label: "分类")
                            FilterButton(label: "账户")
                            FilterButton(label: "全部")
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)

                // Bill List
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 16, pinnedViews: [.sectionHeaders]) {
                        ForEach(billSections) { section in
                            Section(header: Text(section.date).font(.headline).padding(.horizontal)) {
                                ForEach(section.bills) { bill in
                                    BillListRow(bill: bill)
                                        .padding(.horizontal)
                                }
                            }
                        }
                    }
                }
            }
            .background(Color.backgroundLight)
            .navigationTitle("交易记录")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// --- Subviews and Components ---

struct FilterButton: View {
    let label: String

    var body: some View {
        Button(action: {}) {
            HStack {
                Text(label)
                Image(systemName: "chevron.down")
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color.primaryLightBlue)
            .foregroundColor(.textMain)
            .cornerRadius(50)
        }
    }
}

struct BillListRow: View {
    let bill: Bill

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: bill.icon)
                .font(.title2)
                .frame(width: 50, height: 50)
                .background(Color.primaryLightBlue)
                .clipShape(Circle())

            VStack(alignment: .leading) {
                Text(bill.category)
                    .fontWeight(.medium)
                Text(bill.time)
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }

            Spacer()

            Text(String(format: "%.2f", bill.amount))
                .foregroundColor(bill.isIncome ? .green : (bill.amount < 0 ? .primary : .textMain))
                .fontWeight(.medium)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}


// --- Models for the View ---

struct BillSection: Identifiable {
    let id = UUID()
    let date: String
    let bills: [Bill]
}

struct Bill: Identifiable {
    let id = UUID()
    let icon: String
    let category: String
    let time: String
    let amount: Double
    var isIncome: Bool = false
}

// --- Preview ---

struct AllBillsView_Previews: PreviewProvider {
    static var previews: some View {
        AllBillsView()
    }
}

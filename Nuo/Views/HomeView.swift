import SwiftUI

struct HomeView: View {
    @State private var selectedTab = 0
    let recentBills: [BillRecord] = [
        BillRecord(icon: "cup.and.saucer.fill", category: "星巴克咖啡", amount: -45.00, time: "今天, 10:30 AM", merchant: "星巴克", notes: "和同事的午餐", items: [], receiptImageUrl: ""),
        BillRecord(icon: "bag.fill", category: "优衣库购物", amount: -299.00, time: "昨天, 4:15 PM", merchant: "优衣库", notes: "", items: [], receiptImageUrl: ""),
        BillRecord(icon: "dollarsign.circle.fill", category: "工资", amount: 8000.00, time: "10月 2日, 8:00 AM", merchant: "公司", notes: "", items: [], receiptImageUrl: "")
    ]

    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Color.backgroundLight.edgesIgnoringSafeArea(.all)

                ScrollView {
                    VStack(spacing: 24) {
                        BudgetCardView()

                        TransactionInputView(selectedTab: $selectedTab)

                        RecentBillsView(bills: recentBills)
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack {
                        Image(systemName: "smallcircle.filled.circle")
                            .font(.title)
                        Text("小诺记账")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    AsyncImage(url: URL(string:"https://lh3.googleusercontent.com/aida-public/AB6AXuBBYB7EvlI0z9Y6SPtcINCH0FDy4Vd8yEVzzARcrK2rEQtteeASUaBwgNXhLOEHQKsiEXJ8NZ5329WTJKJ5X1866gCmeIBZ6yqIDQZ1qHe4uwg1ULKRpWQ4np7EeQkOCAHxXih-nK8NsrZiUuDiaurIgMeOjfaFnma0lsRk5Dvs3V2jSRHJcsaoVIEOlDAeAMkFimrPwsQ96H_657SxWoVFtOWCYYuL_3KjOE8h9ADgy4Yi8e_DD8lKX0GWvMRhQ_k3qIrgbsXZQaxF")) { image in
                        image.resizable()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                }
            }
        }
    }
}

struct BudgetCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("本月预算")
                    .font(.subheadline)
                    .foregroundColor(.textSecondary)
                Spacer()
            }

            Text("¥1,500 / ¥4,000")
                .font(.title2)
                .fontWeight(.bold)

            HStack {
                ProgressView(value: 0.38)
                    .progressViewStyle(LinearProgressViewStyle(tint: .primaryGreen))
                Text("38%")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.textSecondary)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct TransactionInputView: View {
    @Binding var selectedTab: Int

    var body: some View {
        VStack {
            Picker("Input method", selection: $selectedTab) {
                Text("拍照记账").tag(0)
                Text("文字输入").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.bottom)

            if selectedTab == 0 {
                PhotoInputView()
            } else {
                TextInputView()
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct PhotoInputView: View {
    var body: some View {
        VStack {
            HStack(spacing: 16) {
                ForEach(0..<3) { _ in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.backgroundLight)
                        .frame(width: 64, height: 64)
                        .overlay(
                            Image(systemName: "photo.on.rectangle")
                                .foregroundColor(.textSecondary)
                        )
                }
                Spacer()
            }
            .padding(.bottom)

            Button(action: {}) {
                HStack {
                    Image(systemName: "camera.fill")
                    Text("拍照记账")
                }
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.primaryGreen)
                .foregroundColor(Color.textMain)
                .cornerRadius(12)
            }
        }
    }
}

struct TextInputView: View {
    @State private var text = ""

    var body: some View {
        VStack {
            TextEditor(text: $text)
                .frame(height: 100)
                .padding(8)
                .background(Color.backgroundLight)
                .cornerRadius(8)
                .overlay(
                    VStack {
                        if text.isEmpty {
                            Text("输入消费信息，AI将自动识别\n例如：午餐15元，打车...")
                                .foregroundColor(.textSecondary)
                                .padding(14)
                                .allowsHitTesting(false)
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                )

            Button(action: {}) {
                Text("帮我记✨")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.textMain)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
    }
}

struct RecentBillsView: View {
    let bills: [BillRecord]

    var body: some View {
        VStack(alignment: .leading) {
            Text("最近账单")
                .font(.headline)
                .padding(.bottom, 8)

            ForEach(bills) { bill in
                NavigationLink(destination: RecordDetailView(record: bill)) {
                    BillRow(record: bill)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

struct BillRow: View {
    let record: BillRecord

    var body: some View {
        HStack {
            Image(systemName: record.icon)
                .frame(width: 40, height: 40)
                .background(Color.backgroundLight)
                .cornerRadius(8)

            VStack(alignment: .leading) {
                Text(record.category)
                    .fontWeight(.medium)
                Text(record.time)
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }

            Spacer()

            Text(String(format: "%.2f", record.amount))
                .foregroundColor(record.amount >= 0 ? .green : .red)
                .fontWeight(.medium)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}

import SwiftUI
import Charts

struct AnalysisView: View {
    @State private var selectedTimeRange = "本月"
    let timeRanges = ["本周", "本月", "本年"]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    Picker("Time Range", selection: $selectedTimeRange) {
                        ForEach(timeRanges, id: \.self) { range in
                            Text(range)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.horizontal)

                    SummaryCards()

                    MonthlyTrendChart()

                    CategoryDonutChart()

                    TopSpendingList()
                }
                .padding(.vertical)
            }
            .background(Color.backgroundLight)
            .navigationTitle("消费分析")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// --- Subviews ---

struct SummaryCards: View {
    var body: some View {
        HStack(spacing: 16) {
            SummaryCard(title: "总支出", amount: "¥8,450", color: .red)
            SummaryCard(title: "总收入", amount: "¥15,000", color: .green)
        }
        .padding(.horizontal)
    }
}

struct MonthlyTrendChart: View {
    // Dummy data
    let weeklySpending: [Double] = [1800, 2200, 1500, 2950]

    var body: some View {
        VStack(alignment: .leading) {
            Text("月度支出趋势")
                .font(.headline)
            Text("¥8,450.00")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("10月1日 - 10月31日")
                .font(.caption)
                .foregroundColor(.textSecondary)

            Chart {
                ForEach(weeklySpending.indices, id: \.self) { index in
                    LineMark(
                        x: .value("Week", "第\(index + 1)周"),
                        y: .value("Spending", weeklySpending[index])
                    )
                }
            }
            .frame(height: 200)
            .chartYAxis(.hidden)
            .chartXAxis {
                AxisMarks(values: .automatic) { _ in
                    AxisGridLine()
                    AxisTick()
                    AxisValueLabel()
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct CategoryDonutChart: View {
    let categories = [
        CategorySpending(name: "餐饮", percentage: 0.30, color: .chartPurple),
        CategorySpending(name: "购物", percentage: 0.25, color: .chartYellow),
        CategorySpending(name: "交通", percentage: 0.20, color: .chartBlue),
        CategorySpending(name: "娱乐", percentage: 0.15, color: .chartOrange),
    ]

    var body: some View {
        VStack(alignment: .leading) {
            Text("消费分类占比")
                .font(.headline)

            HStack {
                ZStack {
                    Chart(categories) { category in
                        SectorMark(
                            angle: .value("Percentage", category.percentage),
                            innerRadius: .ratio(0.618)
                        )
                        .foregroundStyle(category.color)
                    }
                    VStack {
                        Text("总支出")
                            .font(.caption)
                            .foregroundColor(.textSecondary)
                        Text("¥8,450")
                            .fontWeight(.bold)
                    }
                }
                .frame(width: 150, height: 150)

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(categories) { category in
                        HStack {
                            Circle().fill(category.color).frame(width: 10, height: 10)
                            Text(category.name)
                            Spacer()
                            Text("\(Int(category.percentage * 100))%")
                                .foregroundColor(.textSecondary)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct TopSpendingList: View {
    let topSpends = [
        SpendingItem(rank: 1, name: "海底捞火锅", category: "餐饮", amount: -458.00),
        SpendingItem(rank: 2, name: "Apple Store", category: "购物", amount: -399.00),
        SpendingItem(rank: 3, name: "滴滴出行", category: "交通", amount: -120.50),
    ]

    var body: some View {
        VStack(alignment: .leading) {
            Text("支出TOP 5")
                .font(.headline)

            VStack(spacing: 16) {
                ForEach(topSpends) { item in
                    HStack {
                        Text("\(item.rank)")
                            .font(.caption)
                            .fontWeight(.bold)
                            .frame(width: 24, height: 24)
                            .background(Color.backgroundLight)
                            .clipShape(Circle())

                        VStack(alignment: .leading) {
                            Text(item.name)
                            Text(item.category)
                                .font(.caption)
                                .foregroundColor(.textSecondary)
                        }

                        Spacer()

                        Text(String(format: "%.2f", item.amount))
                            .fontWeight(.medium)
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

// --- Reusable Components & Models ---

struct SummaryCard: View {
    let title: String
    let amount: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.textSecondary)
            Text(amount)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct CategorySpending: Identifiable {
    let id = UUID()
    let name: String
    let percentage: Double
    let color: Color
}

struct SpendingItem: Identifiable {
    let id = UUID()
    let rank: Int
    let name: String
    let category: String
    let amount: Double
}


// --- Preview ---

struct AnalysisView_Previews: PreviewProvider {
    static var previews: some View {
        AnalysisView()
    }
}

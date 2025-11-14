import SwiftUI

struct RecordDetailView: View {
    let record: BillRecord

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                OriginalInfoCard(imageUrl: record.receiptImageUrl)
                BillInfoCard(record: record)
                DetailedListCard(items: record.items)
                DeleteButton()
            }
            .padding()
        }
        .background(Color.backgroundLight)
        .navigationTitle("记录详情")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("编辑") {}
                    .foregroundColor(.primaryGreen)
            }
        }
    }
}

// --- Subviews ---

struct OriginalInfoCard: View {
    let imageUrl: String

    var body: some View {
        VStack(alignment: .leading) {
            Text("原始信息")
                .font(.headline)
                .padding([.top, .horizontal])

            AsyncImage(url: URL(string: imageUrl)) { image in
                image.resizable()
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.1))
                    .overlay(ProgressView())
            }
            .aspectRatio(4/3, contentMode: .fit)
            .cornerRadius(12)
            .padding()
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct BillInfoCard: View {
    let record: BillRecord

    var body: some View {
        VStack(alignment: .leading) {
            Text("账单信息")
                .font(.headline)
                .padding([.top, .horizontal])

            VStack {
                InfoRow(icon: "folder", title: "类别", value: record.category)
                InfoRow(icon: "dollarsign.circle", title: "金额", value: String(format: "¥%.2f", record.amount))
                InfoRow(icon: "calendar", title: "时间", value: record.time)
                InfoRow(icon: "storefront", title: "商家", value: record.merchant)
                InfoRow(icon: "note.text", title: "备注", value: record.notes)
            }
            .padding(.vertical)
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct DetailedListCard: View {
    let items: [BillItem]

    var body: some View {
        VStack(alignment: .leading) {
            Text("详细清单")
                .font(.headline)
                .padding([.top, .horizontal])

            VStack(spacing: 16) {
                ForEach(items) { item in
                    HStack {
                        Image(systemName: item.icon)
                            .frame(width: 32)
                        Text(item.name)
                        Spacer()
                        Text(item.quantity)
                            .foregroundColor(.textSecondary)
                    }
                }
            }
            .padding()
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct DeleteButton: View {
    var body: some View {
        Button(action: {}) {
            Text("删除记录")
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red.opacity(0.1))
                .foregroundColor(.red)
                .cornerRadius(12)
        }
    }
}


// --- Reusable Components ---

struct InfoRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: 40, height: 40)
                .background(Color.backgroundLight)
                .clipShape(Circle())

            Text(title)
                .foregroundColor(.textSecondary)

            Spacer()

            Text(value)
            Image(systemName: "chevron.right")
                .foregroundColor(.textSecondary)
        }
        .padding(.horizontal)
        .frame(minHeight: 56)
    }
}

// --- Preview ---

struct RecordDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            RecordDetailView(record: BillRecord(
                icon: "cup.and.saucer.fill",
                category: "餐饮美食",
                amount: 88.00,
                time: "2023-10-27 12:30",
                merchant: "星巴克",
                notes: "和同事的午餐",
                items: [
                    BillItem(name: "咖啡", quantity: "两杯", icon: "cup.and.saucer.fill"),
                    BillItem(name: "蛋糕", quantity: "一个", icon: "birthday.cake.fill")
                ],
                receiptImageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCkpMg3z1_Y5UPnDY4B1E2KKgh66336ZcoBqtRE0Uu2p2VAbsOR0FuPpPni8q0SiDg0gVU2NArkYTw07nFBKw-Cd36jedLFnlke7hNNYnbsp5mfRXTnknMNjLdOBF-oNL5SMi-Eubw3a8II8sUJOZzRm4QBalpSZkrMbTz_4z8oF-EQwzkCIzbm-OoiEeHPVnYphc8XiE_cBQ4Hg9c6yjkBbH2KujlpLhWedhIKPpn_kC8jfr0fFNenk-uRLSrOcJPX7YsSExRz3Nb2"
            ))
        }
    }
}

import SwiftUI

struct WelcomeView: View {
    var onGetStarted: () -> Void

    var body: some View {
        VStack {
            Spacer()

            // Mascot Image
            AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuASOmtlKOMB_9GSvImGJlgkiVoxLMORWwQwv3iQ_SgHMuHgH9xnSfQAlLOJ--GdiZiZpILreofrjoxbMTxHGfDX2wckNPGJYEnRvsKAOET0n2Nsp1FR7LdilavBmuRPa6aVBWaOx8mq3-N2rqoMnJxqr_plHqxSQ1pgTZD4ae5c1S6WXCy7dgchVp5oCGhRkiRxNiac9RHpduVVPAhNUql9aiejaL2HOFU6b-8tu-i5fk-YvsXZVvPNXq347cnhQf23c7HCkhX31en7")) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .aspectRatio(contentMode: .fit)
            .frame(maxWidth: 280)

            // Welcome Text
            Text("欢迎使用小诺记账")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 48)

            Text("拍照或文字，轻松记账。AI 自动识别，账目清晰明了。")
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .padding(.top, 8)

            // Feature Highlights
            VStack(spacing: 16) {
                FeatureRow(
                    icon: "photo_camera",
                    title: "拍照记账",
                    subtitle: "拍下小票，自动提取金额品类"
                )
                FeatureRow(
                    icon: "edit_square",
                    title: "文字输入",
                    subtitle: "一句话描述，智能识别账目信息"
                )
            }
            .padding(.top, 32)

            Spacer()

            // Get Started Button
            Button(action: onGetStarted) {
                Text("开始体验")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.primaryGreen)
                    .foregroundColor(Color.textMain)
                    .cornerRadius(50)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .background(Color.backgroundLight)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title)
                .frame(width: 48, height: 48)
                .background(Color.primaryGreen.opacity(0.2))
                .foregroundColor(.primaryGreen)
                .clipShape(Circle())

            VStack(alignment: .leading) {
                Text(title)
                    .fontWeight(.bold)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView(onGetStarted: {})
    }
}

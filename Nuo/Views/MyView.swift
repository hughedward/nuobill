import SwiftUI

struct MyView: View {
    var body: some View {
        NavigationView {
            VStack {
                Spacer()

                // Mascot and Message
                VStack {
                    AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuBFC4J_JDzVXgz3paF7Cau19_fJ4n46OmGGyyRYH129AYU70aRUp5-An-zRMecahLiqMSZR2Vdj8mCAvYnURI9HV8d3gwa_vnYi79iabGEW7OCUOMu5IP6GVwA-lgmqpvJuPcg_77snPPS1eCZ-9UyycxZ5rXP5HFU8ideh08GeH5nXHHDvQDm4QK1PgIdLp67bXOr4Dp_Q-tDIO-aGxQRHb_sjABXQAkrmzkSEixBk5PUDMw6AYe44vdvLThkgPgrEI26CKfgIX0pA")) { image in
                        image.resizable()
                    } placeholder: {
                        ProgressView()
                    }
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 200)
                    .padding()
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)

                    Text("不管何时，小诺会一直陪伴你！")
                        .foregroundColor(.textSecondary)
                        .padding(.top, 24)
                }

                Spacer()

                // Action Buttons
                VStack(spacing: 16) {
                    Button(action: {}) {
                        Text("反馈")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.feedbackButton)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }

                    Button(action: {}) {
                        Text("关于小诺")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.feedbackButton)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 40)

                Spacer()
            }
            .frame(maxWidth: .infinity)
            .background(
                RadialGradient(gradient: Gradient(colors: [Color.backgroundLight, Color.backgroundLight.opacity(0.8)]), center: .center, startRadius: 2, endRadius: 650)
                    .overlay(
                        Circle()
                            .stroke(Color.gray.opacity(0.1), lineWidth: 1)
                            .frame(width: 24, height: 24)
                            .opacity(0) // A bit complex to replicate the dot grid, so simplifying
                    )
            )
            .navigationBarHidden(true)
        }
    }
}

struct MyView_Previews: PreviewProvider {
    static var previews: some View {
        MyView()
    }
}

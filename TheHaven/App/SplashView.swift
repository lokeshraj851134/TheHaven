import SwiftUI

struct SplashView: View {

    @State private var goNext = false

    var body: some View {
        ZStack {

            Image("bg_premium")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .overlay(
                    Color.black.opacity(0.07)
                )

            GeometryReader { geo in
                Image("splash_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 600)
                    .shadow(
                        color: Color.white.opacity(0.6),
                        radius: 18
                    )
                    .position(
                        x: geo.size.width / 2,
                        y: geo.size.height * 0.48   // 👈 tumhara value
                    )
            }

            // 🔑 THIS IS REQUIRED
            NavigationLink(
                destination: GetStartedView(),
                isActive: $goNext
            ) {
                EmptyView()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                goNext = true
            }
        }
    }
}

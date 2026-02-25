import SwiftUI

struct GetStartedView: View {

    var body: some View {
        ZStack {

            Image("bg_premium")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack(spacing: 16) {

                // ✅ SPOON IMAGE INSIDE CIRCLE
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 120, height: 120)
                        .shadow(radius: 15)

                    Image("spoon_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                }
                .offset(y: -40)

                Text("Welcome to")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                Text("The Haven")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Home of Great Recipes")
                    .font(.footnote)
                    .foregroundColor(.gray)

                NavigationLink {
                    LoginView()
                } label: {
                    Text("Get Started")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [Color.purple, Color.pink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(28)
                }
                .padding(.top, 8)
            }
            .padding(.top, 40)
            .padding(28)
            .background(Color.white.opacity(0.9))
            .cornerRadius(30)
            .shadow(color: .black.opacity(0.2), radius: 25)
            .padding(.horizontal, 28)
        }
        .navigationBarBackButtonHidden(true)
    }
}

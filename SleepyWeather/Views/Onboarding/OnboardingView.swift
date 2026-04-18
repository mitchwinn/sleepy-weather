import SwiftUI

struct OnboardingView: View {
    @Environment(WeatherViewModel.self) private var viewModel
    @State private var currentPage = 0
    @State private var stars = StarData.generate()

    var body: some View {
        ZStack {
            SpaceBackground(stars: stars)

            VStack(spacing: 0) {
                pageIndicator
                    .padding(.top, 72)
                    .padding(.bottom, 8)

                tabPages
            }
        }
        .ignoresSafeArea()
    }

    private var pageIndicator: some View {
        HStack(spacing: 8) {
            ForEach(0..<2, id: \.self) { i in
                Capsule()
                    .fill(currentPage == i ? Color.white : Color.white.opacity(0.25))
                    .frame(width: currentPage == i ? 26 : 8, height: 8)
                    .animation(.spring(duration: 0.4, bounce: 0.5), value: currentPage)
            }
        }
    }

    private var tabPages: some View {
        TabView(selection: $currentPage) {
            WelcomePageView(onContinue: {
                withAnimation(.spring(duration: 0.5)) { currentPage = 1 }
            })
            .tag(0)

            LocationPermissionPageView(
                onAllow: { viewModel.completeOnboarding() },
                onSkip:  { viewModel.hasCompletedOnboarding = true }
            )
            .tag(1)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
    }
}

// MARK: - Welcome Page

private struct WelcomePageView: View {
    let onContinue: () -> Void

    @State private var glowPulse = false
    @State private var appeared = false

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            appIcon
                .padding(.bottom, 48)

            appTitle
                .padding(.bottom, 48)

            CosmicButton(title: "Begin Journey", action: onContinue)
                .padding(.horizontal, 40)
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 20)

            Spacer()
            Spacer()
        }
        .onAppear {
            glowPulse = true
            withAnimation(.easeOut(duration: 0.8).delay(0.3)) {
                appeared = true
            }
        }
    }

    private var appIcon: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 0.30, green: 0.15, blue: 0.60).opacity(0.55),
                            .clear,
                        ],
                        center: .center,
                        startRadius: 20,
                        endRadius: 110
                    )
                )
                .frame(width: 200, height: 200)
                .scaleEffect(glowPulse ? 1.12 : 1.0)
                .animation(
                    .easeInOut(duration: 2.8).repeatForever(autoreverses: true),
                    value: glowPulse
                )
                .blur(radius: 18)

            Image(systemName: "cloud.moon.stars.fill")
                .font(.system(size: 88))
                .foregroundStyle(
                    .linearGradient(
                        colors: [.white, Color(red: 0.72, green: 0.82, blue: 1.0)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .symbolEffect(.breathe, isActive: glowPulse)
                .shadow(color: Color(red: 0.5, green: 0.6, blue: 1.0).opacity(0.7), radius: 24)
        }
    }

    private var appTitle: some View {
        VStack(spacing: 14) {
            Text("SLEEPY WEATHER")
                .font(.system(size: 30, weight: .thin))
                .tracking(8)
                .foregroundStyle(.white)

            Text("Cosmic forecasts for\nearthly explorers")
                .font(.system(size: 18, weight: .light))
                .foregroundStyle(.white.opacity(0.60))
                .multilineTextAlignment(.center)
                .lineSpacing(5)
        }
    }
}

// MARK: - Location Permission Page

private struct LocationPermissionPageView: View {
    let onAllow: () -> Void
    let onSkip:  () -> Void

    @State private var rings = false
    @State private var appeared = false

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            locationIcon
                .padding(.bottom, 52)

            locationText
                .padding(.bottom, 48)

            VStack(spacing: 18) {
                CosmicButton(title: "Allow Location Access", action: onAllow)
                    .padding(.horizontal, 40)

                Button("Not Now", action: onSkip)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(.white.opacity(0.40))
            }
            .opacity(appeared ? 1 : 0)
            .offset(y: appeared ? 0 : 20)

            Spacer()
            Spacer()
        }
        .onAppear {
            rings = true
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                appeared = true
            }
        }
    }

    private var locationIcon: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .strokeBorder(
                        Color(red: 0.35, green: 0.60, blue: 1.0).opacity(0.18 - Double(i) * 0.04),
                        lineWidth: 1
                    )
                    .frame(
                        width: CGFloat(110 + i * 52),
                        height: CGFloat(110 + i * 52)
                    )
                    .scaleEffect(rings ? 1.08 : 1.0)
                    .animation(
                        .easeInOut(duration: 2.2)
                            .repeatForever(autoreverses: true)
                            .delay(Double(i) * 0.28),
                        value: rings
                    )
            }

            Circle()
                .fill(Color(red: 0.18, green: 0.38, blue: 0.90).opacity(0.15))
                .frame(width: 108, height: 108)

            Image(systemName: "location.circle.fill")
                .font(.system(size: 62))
                .foregroundStyle(
                    .linearGradient(
                        colors: [Color(red: 0.55, green: 0.75, blue: 1.0), .white],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: Color(red: 0.4, green: 0.6, blue: 1.0).opacity(0.8), radius: 20)
        }
    }

    private var locationText: some View {
        VStack(spacing: 14) {
            Text("Where are you\nin the universe?")
                .font(.system(size: 30, weight: .thin))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .tracking(1)

            Text("SleepyWeather uses your location to\ndeliver real‑time forecasts from Apple Weather.")
                .font(.system(size: 15, weight: .light))
                .foregroundStyle(.white.opacity(0.55))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 16)
        }
    }
}

#Preview {
    OnboardingView()
        .environment(WeatherViewModel())
}

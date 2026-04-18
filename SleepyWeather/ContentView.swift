import SwiftUI

struct ContentView: View {
    @Environment(WeatherViewModel.self) private var viewModel

    var body: some View {
        Group {
            if viewModel.hasCompletedOnboarding {
                WeatherView()
            } else {
                OnboardingView()
            }
        }
        .animation(.easeInOut(duration: 0.6), value: viewModel.hasCompletedOnboarding)
    }
}

#Preview {
    ContentView()
        .environment(WeatherViewModel())
}

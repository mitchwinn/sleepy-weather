import SwiftUI

@main
struct SleepyWeatherApp: App {
    @State private var viewModel = WeatherViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
        }
    }
}

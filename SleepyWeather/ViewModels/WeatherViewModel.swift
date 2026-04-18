import SwiftUI
import WeatherKit
import CoreLocation
import Observation

@Observable
final class WeatherViewModel {
    let locationManager = LocationManager()

    var snapshot: WeatherSnapshot?
    var isLoading = false
    var error: Error?

    var hasCompletedOnboarding: Bool = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding") {
        didSet { UserDefaults.standard.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding") }
    }

    private var locationObservationTask: Task<Void, Never>?

    init() {
        locationManager.start()
        startObservingLocation()
    }

    nonisolated func startObservingLocation() {
        locationObservationTask?.cancel()
        locationObservationTask = Task { @MainActor in
            while !Task.isCancelled {
                await withCheckedContinuation { continuation in
                    withObservationTracking {
                        _ = self.locationManager.location
                    } onChange: {
                        continuation.resume()
                    }
                }
                if locationManager.location != nil {
                    await fetchWeather()
                }
            }
        }
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        locationManager.requestPermission()
    }

    func fetchWeather() async {
        guard let location = locationManager.location else { return }
        isLoading = true
        error = nil
        do {
            let weather = try await WeatherService.shared.weather(for: location)
            snapshot = WeatherSnapshot(
                current: weather.currentWeather,
                hourly: weather.hourlyForecast,
                daily: weather.dailyForecast,
                locationName: "My Location"
            )
        } catch {
            self.error = error
        }
        isLoading = false
    }

    nonisolated deinit {
        locationObservationTask?.cancel()
    }
}

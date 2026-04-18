import WeatherKit
import CoreLocation

final class WeatherService {
    static let shared = WeatherService()
    private let service = WeatherKit.WeatherService.shared

    private init() {}

    func weather(for location: CLLocation) async throws -> Weather {
        try await service.weather(for: location)
    }
}

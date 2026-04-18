import CoreLocation
import Observation

@Observable
final class LocationManager: NSObject {
    private var clManager: CLLocationManager?

    var location: CLLocation?
    var authorizationStatus: CLAuthorizationStatus = .notDetermined

    func start() {
        guard clManager == nil else { return }
        let m = CLLocationManager()
        m.delegate = self
        m.desiredAccuracy = kCLLocationAccuracyKilometer
        clManager = m
        authorizationStatus = m.authorizationStatus
    }

    func requestPermission() {
        clManager?.requestWhenInUseAuthorization()
    }

    func requestLocation() {
        clManager?.requestLocation()
    }
}

extension LocationManager: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.last
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {}

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        if authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways {
            manager.requestLocation()
        }
    }
}

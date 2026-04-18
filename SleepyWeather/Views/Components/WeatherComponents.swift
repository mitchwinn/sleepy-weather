import SwiftUI
import WeatherKit

struct WeatherDetailCard: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(.white.opacity(0.65))

            Text(value)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.7)
                .lineLimit(1)

            Text(title)
                .font(.system(size: 10, weight: .regular))
                .foregroundStyle(.white.opacity(0.45))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .opacity(0.35)
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(.white.opacity(0.12), lineWidth: 0.5)
                }
        }
    }
}

struct HourlyForecastCard: View {
    let hour: HourWeather

    var body: some View {
        VStack(spacing: 8) {
            Text(hour.hourFormatted)
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(.white.opacity(0.55))

            Image(systemName: hour.symbolName)
                .font(.system(size: 22))
                .foregroundStyle(.white.opacity(0.85))
                .frame(height: 28)

            Text(hour.temperatureFormatted)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
        }
        .frame(width: 62)
        .padding(.vertical, 16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .opacity(0.28)
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(.white.opacity(0.10), lineWidth: 0.5)
                }
        }
    }
}

struct DailyForecastRow: View {
    let day: DayWeather
    let isLast: Bool

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Text(day.dayFormatted)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(.white)
                    .frame(width: 54, alignment: .leading)

                Image(systemName: day.symbolName)
                    .font(.system(size: 18))
                    .foregroundStyle(.white.opacity(0.75))
                    .frame(width: 28)

                Spacer()

                Text(day.lowFormatted)
                    .font(.system(size: 15))
                    .foregroundStyle(.white.opacity(0.45))

                Text(day.highFormatted)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 46, alignment: .trailing)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)

            if !isLast {
                Divider()
                    .background(.white.opacity(0.08))
                    .padding(.horizontal, 20)
            }
        }
    }
}

struct LoadingView: View {
    @State private var pulse = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "cloud.moon.stars.fill")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.55))
                .scaleEffect(pulse ? 1.06 : 0.94)
                .animation(
                    .easeInOut(duration: 1.6).repeatForever(autoreverses: true),
                    value: pulse
                )

            Text("Scanning the cosmos\u{2026}")
                .font(.system(size: 16, weight: .light))
                .foregroundStyle(.white.opacity(0.45))
                .tracking(1)
        }
        .onAppear { pulse = true }
    }
}

struct LocationDeniedView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "location.slash.fill")
                .font(.system(size: 60))
                .foregroundStyle(.white.opacity(0.45))

            VStack(spacing: 10) {
                Text("Location Unavailable")
                    .font(.system(size: 24, weight: .thin))
                    .foregroundStyle(.white)
                    .tracking(1)

                Text("Enable location access in Settings\nto receive cosmic weather updates.")
                    .font(.system(size: 15, weight: .light))
                    .foregroundStyle(.white.opacity(0.50))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }

            #if os(iOS)
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 28)
            .padding(.vertical, 13)
            .background {
                RoundedRectangle(cornerRadius: 22)
                    .fill(.ultraThinMaterial)
                    .opacity(0.40)
                    .overlay {
                        RoundedRectangle(cornerRadius: 22)
                            .strokeBorder(.white.opacity(0.20), lineWidth: 0.5)
                    }
            }
            #endif
        }
        .padding(.horizontal, 40)
    }
}

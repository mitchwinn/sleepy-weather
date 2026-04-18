import SwiftUI
import CoreLocation
import WeatherKit

struct WeatherView: View {
    @Environment(WeatherViewModel.self) private var viewModel
    @State private var stars = StarData.generate()

    var body: some View {
        ZStack {
            SpaceBackground(stars: stars)
            content
        }
        .ignoresSafeArea()
        .task {
            if viewModel.snapshot == nil {
                await viewModel.fetchWeather()
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        let status = viewModel.locationManager.authorizationStatus

        if let snapshot = viewModel.snapshot {
            WeatherContentView(snapshot: snapshot)
        } else if status == .denied || status == .restricted {
            LocationDeniedView()
        } else {
            LoadingView()
        }
    }
}

// MARK: - Main content

private struct WeatherContentView: View {
    let snapshot: WeatherSnapshot

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                header
                    .padding(.top, 64)

                mainTemperature

                detailCards

                hourlySection

                dailySection
                    .padding(.bottom, 48)
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: Header

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Label(snapshot.locationName, systemImage: "location.fill")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(.white.opacity(0.55))

                Text(Date.now.formatted(.dateTime.weekday(.wide).month().day()))
                    .font(.system(size: 17, weight: .light))
                    .foregroundStyle(.white.opacity(0.85))
            }

            Spacer()
        }
    }

    // MARK: Temperature hero

    private var mainTemperature: some View {
        VStack(spacing: 10) {
            Image(systemName: snapshot.current.symbolName)
                .font(.system(size: 72))
                .foregroundStyle(.white.opacity(0.88))
                .symbolEffect(.breathe)
                .shadow(color: Color(red: 0.5, green: 0.7, blue: 1.0).opacity(0.5), radius: 20)

            Text(snapshot.current.temperatureFormatted)
                .font(.system(size: 100, weight: .ultraLight, design: .rounded))
                .foregroundStyle(.white)
                .monospacedDigit()

            Text(snapshot.current.condition.description.uppercased())
                .font(.system(size: 14, weight: .light))
                .foregroundStyle(.white.opacity(0.60))
                .tracking(3)
        }
    }

    // MARK: Detail cards

    private var detailCards: some View {
        HStack(spacing: 10) {
            WeatherDetailCard(
                icon: "thermometer.medium",
                title: "Feels Like",
                value: snapshot.current.feelsLikeFormatted
            )
            WeatherDetailCard(
                icon: "humidity.fill",
                title: "Humidity",
                value: "\(snapshot.current.humidityPercent)%"
            )
            WeatherDetailCard(
                icon: "wind",
                title: "Wind",
                value: snapshot.current.windSpeedFormatted
            )
            WeatherDetailCard(
                icon: "sun.max.fill",
                title: "UV Index",
                value: "\(snapshot.current.uvIndex.value)"
            )
        }
    }

    // MARK: Hourly forecast

    private var hourlySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionLabel(text: "HOURLY FORECAST")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(snapshot.hourly.prefix(24), id: \.date) { hour in
                        HourlyForecastCard(hour: hour)
                    }
                }
                .padding(.horizontal, 2)
            }
        }
    }

    // MARK: Daily forecast

    private var dailySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionLabel(text: "7‑DAY FORECAST")

            let days = Array(snapshot.daily.prefix(7))
            VStack(spacing: 0) {
                ForEach(Array(days.enumerated()), id: \.element.date) { index, day in
                    DailyForecastRow(day: day, isLast: index == days.count - 1)
                }
            }
            .background {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .opacity(0.28)
                    .overlay {
                        RoundedRectangle(cornerRadius: 20)
                            .strokeBorder(.white.opacity(0.10), lineWidth: 0.5)
                    }
            }
        }
    }
}

#Preview {
    WeatherView()
        .environment(WeatherViewModel())
}

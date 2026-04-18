import WeatherKit
import Foundation

struct WeatherSnapshot {
    let current: CurrentWeather
    let hourly: Forecast<HourWeather>
    let daily: Forecast<DayWeather>
    let locationName: String
}

extension CurrentWeather {
    var temperatureFormatted: String {
        Measurement(value: temperature.value.rounded(), unit: temperature.unit)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }

    var feelsLikeFormatted: String {
        Measurement(value: apparentTemperature.value.rounded(), unit: apparentTemperature.unit)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }

    var humidityPercent: Int {
        Int(humidity * 100)
    }

    var windSpeedFormatted: String {
        wind.speed.formatted(.measurement(width: .abbreviated, usage: .wind))
    }
}

extension HourWeather {
    var hourFormatted: String {
        date.formatted(.dateTime.hour())
    }

    var temperatureFormatted: String {
        Measurement(value: temperature.value.rounded(), unit: temperature.unit)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }
}

extension DayWeather {
    var dayFormatted: String {
        Calendar.current.isDateInToday(date)
            ? "Today"
            : date.formatted(.dateTime.weekday(.abbreviated))
    }

    var highFormatted: String {
        Measurement(value: highTemperature.value.rounded(), unit: highTemperature.unit)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }

    var lowFormatted: String {
        Measurement(value: lowTemperature.value.rounded(), unit: lowTemperature.unit)
            .formatted(.measurement(width: .abbreviated, usage: .weather))
    }
}

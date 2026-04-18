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
        temperature.formatted(.measurement(width: .abbreviated, usage: .weather))
    }

    var feelsLikeFormatted: String {
        apparentTemperature.formatted(.measurement(width: .abbreviated, usage: .weather))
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
        temperature.formatted(.measurement(width: .abbreviated, usage: .weather))
    }
}

extension DayWeather {
    var dayFormatted: String {
        Calendar.current.isDateInToday(date)
            ? "Today"
            : date.formatted(.dateTime.weekday(.abbreviated))
    }

    var highFormatted: String {
        highTemperature.formatted(.measurement(width: .abbreviated, usage: .weather))
    }

    var lowFormatted: String {
        lowTemperature.formatted(.measurement(width: .abbreviated, usage: .weather))
    }
}

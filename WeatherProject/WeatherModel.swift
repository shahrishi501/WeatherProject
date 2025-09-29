//
//  WeatherModel.swift
//  WeatherProject
//
//  Created by Rishi Shah on 29/09/25.
//

import Foundation

// MARK: - Top Level
struct OneCallResponse: Codable {
    let lat: Double
    let lon: Double
    let timezone: String
    let timezone_offset: Int
    let current: CurrentWeather
    let hourly: [HourlyWeather]
    let daily: [DailyWeather]
    let alerts: [WeatherAlert]?
}

// MARK: - Current Weather
struct CurrentWeather: Codable {
    let dt: Int
    let sunrise: Int
    let sunset: Int
    let temp: Double
    let feels_like: Double
    let pressure: Int
    let humidity: Int
    let clouds: Int
    let wind_speed: Double
    let weather: [WeatherCondition]
}

// MARK: - Hourly Forecast
struct HourlyWeather: Codable {
    let dt: Int
    let temp: Double
    let feels_like: Double
    let humidity: Int
    let clouds: Int
    let wind_speed: Double
    let weather: [WeatherCondition]
    let pop: Double
}

// MARK: - Daily Forecast
struct DailyWeather: Codable {
    let dt: Int
    let sunrise: Int
    let sunset: Int
    let moonrise: Int
    let moonset: Int
    let moon_phase: Double
    let summary: String?
    let temp: DailyTemperature
    let feels_like: DailyFeelsLike
    let pressure: Int
    let humidity: Int
    let wind_speed: Double
    let weather: [WeatherCondition]
    let clouds: Int
    let pop: Double
    let rain: Double?
    let uvi: Double
}

struct DailyTemperature: Codable {
    let day, min, max, night, eve, morn: Double
}

struct DailyFeelsLike: Codable {
    let day, night, eve, morn: Double
}

// MARK: - Common
struct WeatherCondition: Codable {
    let id: Int
    let main: String
    let description: String
    let icon: String
}

// MARK: - Alerts
struct WeatherAlert: Codable {
    let sender_name: String
    let event: String
    let start: Int
    let end: Int
    let description: String
}

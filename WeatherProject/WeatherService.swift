//
//  WeatherService.swift
//  WeatherProject
//
//  Created by Rishi Shah on 29/09/25.
//

import Foundation

class WeatherService{
    private let apiKey = "6ae5f650978cb606a04f1398e98f723d"
    
    func fetchWeather(lat: Double, lon: Double) async throws -> OneCallResponse {
            let urlString = "https://api.openweathermap.org/data/3.0/onecall?lat=\(lat)&lon=\(lon)&exclude=minutely&units=metric&appid=\(apiKey)"
            guard let url = URL(string: urlString) else { throw URLError(.badURL) }

            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode(OneCallResponse.self, from: data)
        }
}

//
//  WeatherViewModel.swift
//  WeatherProject
//
//  Created by Rishi Shah on 29/09/25.
//

import SwiftUI
internal import Combine

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var weather: OneCallResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = WeatherService()

    // Example Cupertino coords (37.3230° N, 122.0322° W)
    func loadWeather(lat: Double = 33.44, lon: Double = -94.04) async {
        isLoading = true
        errorMessage = nil
        do {
            let result = try await service.fetchWeather(lat: lat, lon: lon)
            self.weather = result
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}


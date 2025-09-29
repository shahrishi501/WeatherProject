//
//  ContentView.swift
//  WeatherProject
//
//  Created by Rishi Shah on 29/09/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @State private var isNight = false

    var body: some View {
        ZStack {
            BackgroundView(isNight: $isNight)

            VStack {
                CityNameView(cityName: viewModel.weather?.timezone ?? "Loading...")

                if viewModel.isLoading {
                    ProgressView("Fetching Weather...")
                        .foregroundColor(.white)
                        .padding()
                } else if let weather = viewModel.weather {
                    MainWeatherStatusView(
                        imageText: iconName(for: weather.current.weather.first?.icon),
                        temperature: Int(weather.current.temp)
                    )

                    // Show next 5 daily forecasts
                    HStack(spacing: 20) {
                        ForEach(weather.daily.prefix(5), id: \.dt) { day in
                            WeeklyView(
                                dayOfWeek: dayOfWeek(from: day.dt),
                                imageName: iconName(for: day.weather.first?.icon),
                                temp: Int(day.temp.day)
                            )
                        }
                    }

                    if let alert = weather.alerts?.first {
                        Text("⚠️ \(alert.event)")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.yellow)
                            .padding(.top, 8)
                    }

                } else if let error = viewModel.errorMessage {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                        .padding()
                }

                Spacer()

                Button {
                    isNight.toggle()
                } label: {
                    ButtonTextView(
                        buttonText: "Change day time",
                        textColor: .blue,
                        backgroundColor: .white
                    )
                }

                Spacer()
            }
        }
        .task {
            await viewModel.loadWeather()
        }
    }

    // Helpers
    private func dayOfWeek(from dt: Int) -> String {
        let date = Date(timeIntervalSince1970: TimeInterval(dt))
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        return formatter.string(from: date).uppercased()
    }

    private func iconName(for code: String?) -> String {
        // Map OpenWeather icon codes to SF Symbols fallback
        guard let code = code else { return "cloud.fill" }
        if code.hasPrefix("01") { return "sun.max.fill" }
        if code.hasPrefix("02") { return "cloud.sun.fill" }
        if code.hasPrefix("03") || code.hasPrefix("04") { return "cloud.fill" }
        if code.hasPrefix("09") || code.hasPrefix("10") { return "cloud.rain.fill" }
        if code.hasPrefix("11") { return "cloud.bolt.fill" }
        if code.hasPrefix("13") { return "snow" }
        if code.hasPrefix("50") { return "cloud.fog.fill" }
        return "cloud.fill"
    }
}

#Preview {
    ContentView()
}



struct WeeklyView: View{
    
    var dayOfWeek: String
    var imageName: String
    var temp: Int
    
    var body: some View{
        VStack{
            Text(dayOfWeek)
                .font(.system(size: 20, weight: .medium, design: .default))
                .foregroundColor(.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .frame(width: 50, height: 50)
                .aspectRatio(contentMode: .fit)
            Text("\(temp)°")
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(.white)
            
            
        }
    }
}

struct BackgroundView: View{
    @Binding var isNight:  Bool
    var body: some View{
        LinearGradient(
            gradient: Gradient(colors: [isNight ? .black : .blue, isNight ? .gray : Color("lightBlue")]), startPoint: .topLeading, endPoint: .bottomTrailing
                    )
                    .edgesIgnoringSafeArea(.all)
    }
}


struct CityNameView: View{
    var cityName: String
    var body: some View{
        Text(cityName)
            .font(.system(size: 32,weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
}

struct MainWeatherStatusView: View {
    var imageText: String
    var temperature: Int

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: imageText)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)

            Text("\(temperature)°C")
                .font(.system(size: 70, weight: .medium))
                .foregroundColor(.white)
        }
        .padding(.bottom)
    }
}


struct ButtonTextView: View {
    var buttonText: String
    var textColor: Color
    var backgroundColor: Color
    var body: some View {
        Text(buttonText)
            .frame(width: 280, height: 50)
            .font(.system(size: 25, weight: .bold, design: .default))
            .foregroundColor(textColor)
            .background(backgroundColor)
            .cornerRadius(10)
    }
}

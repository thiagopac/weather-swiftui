//
//  ContentView.swift
//  Weatherly
//
//  Created by Thiago Castro on 05/02/26.
//


import SwiftUI

struct ContentView: View {
    
    @State private var city: String = ""
    @State private var isFetchingWeather: Bool = false
    @State private var weather: Weather?
    @State private var displayedCity: String = ""
    
    let geocodingClient = GeocodingClient()
    let weatherClient = WeatherClient()
    
    private func fetchWeather() async {
        
        do {
            guard let location = try await geocodingClient.coordinateByCity(city) else { return }
            weather  = try await weatherClient.fetchWeather(location: location)
        } catch {
            print(error)
        }
    }
    
    var body: some View {
        VStack {
            TextField("City", text: $city)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    isFetchingWeather = true
                }
                .task(id: isFetchingWeather) {
                    if isFetchingWeather {
                        await fetchWeather()
                        isFetchingWeather = false
                        displayedCity = city
                    }
                }
                .overlay(alignment: .trailing) {
                        if !city.isEmpty {
                            Button {
                                city = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(Color("MutedText"))
                            }
                            .padding(.trailing, 8)
                        }
                    }
            
            Spacer()
            
            if let weather {
                Text("\(displayedCity)")
                    .foregroundStyle(.gray)
                    .font(.system(size: 40))
                Text(MeasurementFormatter.temperature(value: weather.temp))
                    .font(.system(size: 80))
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

//
//  Weather.swift
//  Weatherly
//
//  Created by Thiago Castro on 05/02/26.
//

import Foundation

struct WeatherResponse: Decodable {
    let main: Weather
}

struct Weather: Decodable {
    let temp: Double
}

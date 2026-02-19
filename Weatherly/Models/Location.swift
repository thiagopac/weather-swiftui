//
//  Location.swift
//  Weatherly
//
//  Created by Thiago Castro on 05/02/26.
//


import Foundation

struct Location: Decodable {
    let name: String
    let lat: Double
    let lon: Double
}

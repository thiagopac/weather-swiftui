# Weatherly

`Weatherly` is a small iOS sample app that demonstrates weather fetching with SwiftUI and `async/await`.

## Purpose

This repository is designed to share practical knowledge with quick, easy-to-consume examples, especially:

- API consumption with `URLSession`
- Chained network calls (geocoding -> weather)
- Simple JSON decoding into Swift models
- Basic state-driven UI updates in SwiftUI

## What this project does

- Lets you search for a city
- Fetches coordinates from OpenWeather geocoding API
- Fetches current weather data using latitude/longitude
- Displays city name and temperature
- Keeps the code simple and beginner-friendly

## How requests work in this project

1. User submits a city name.
2. `GeocodingClient` fetches coordinates for that city.
3. `WeatherClient` fetches weather using those coordinates.
4. The UI updates when the response is decoded.

## API Key

This project currently uses OpenWeather endpoints.
Set your API key in `Constants.Keys.weatherAPIKey`.

If you also want a free API key for separate movie API practice, OMDb provides one with up to **1000 daily requests**:

- https://www.omdbapi.com/apikey.aspx

## Goal

Provide a minimal reference to learn straightforward API integration patterns in SwiftUI.

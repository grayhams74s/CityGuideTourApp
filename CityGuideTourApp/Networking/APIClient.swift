//
//  APIClient.swift
//  CityTour
//
//  Created by felix angcot jr on 2/15/26.
//

import Foundation
import CoreLocation


//CLLocation = latitude and longitude


class APIClient {
    
    
    private let baseURL = "https://maps.googleapis.com/maps/api/place/nearbysearch/json"
    private let googlePlacesKey = "YOUR_API_KEY_HERE"
    
    private func responseType(statusCode: Int) -> ResponseType {
        //200-299 = ok
        //400-499 = bad request
        //500-599 = server is wrong
        
        switch statusCode {
        case 200..<300:
            return ResponseType.success
        case 400..<500:
            return ResponseType.clientError
        case 500..<600:
            return ResponseType.serverError
        default:
            break
        }
        return ResponseType.undefined
    }
    
    func getPlaces(forKeyword keyword: String, location: CLLocation) async -> Result<PlacesResponseModel, PlacesError> {
        guard let url = createURL(location: location, keyword: keyword) else {
            return .failure(PlacesError.invalidURL)
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let response = response as? HTTPURLResponse else {
                return .failure(.apiError)
            }
            let responseType = responseType(statusCode: response.statusCode)
            
            switch responseType {
                case .serverError, .undefined:
                    print("DEBUG: error in request")
                return .failure(.invalidResponse)
                case .clientError:
                print("DEBUG: Bad Server Request")
                return .failure(.apiError)
                case .success:
                let decodedJSON = try JSONDecoder().decode(PlacesResponseModel.self, from: data)
                return .success(decodedJSON)
            }
            

        } catch {
            print(error.localizedDescription)
            return .failure(.invalidResponse)
        }
    }
    
    
    //location
    //radius
    //keyword
    
    private func createURL(location: CLLocation, keyword: String) -> URL? {
        var urlComponents = URLComponents(string: baseURL)!
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "location", value: String(location.coordinate.latitude) + "," + String(location.coordinate.longitude)),
            URLQueryItem(name: "rankby", value: "distance"),
            URLQueryItem(name: "keyword", value: keyword),
            URLQueryItem(name: "key", value: googlePlacesKey),
        ]
        urlComponents.queryItems = queryItems
        return urlComponents.url
    }
    
}

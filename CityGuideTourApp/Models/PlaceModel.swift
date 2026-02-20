//
//  PlaceModel.swift
//  CityTour
//
//  Created by felix angcot jr on 2/15/26.
//

import Foundation

struct PlaceModel {
    let id: String
    let name: String
    let photoURL: URL
    let rating: Double
    let address: String
}

extension PlaceModel {
    init(from apiModel: PlaceDetailResponseModel, apiKey: String) {
        self.id = apiModel.placeId
        self.name = apiModel.name
        self.rating = apiModel.rating ?? 0.0
        self.address = apiModel.vicinity
        
        // Construct photo URL from photo reference
        if let photoReference = apiModel.photos?.first?.photoReference {
            let photoURLString = "https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=\(photoReference)&key=\(apiKey)"
            self.photoURL = URL(string: photoURLString) ?? URL(string: "https://via.placeholder.com/400")!
        } else {
            // Fallback placeholder image
            self.photoURL = URL(string: "https://via.placeholder.com/400")!
        }
    }
}

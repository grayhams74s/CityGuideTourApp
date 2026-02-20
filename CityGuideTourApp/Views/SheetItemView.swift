//
//  SheetItemView.swift
//  CityGuideTourApp
//
//  Created by felix angcot jr on 2/20/26.
//

import SwiftUI

struct SheetItemView: View {
     @State var places: PlacesRowModel
     @State var selectedKeyword: Keyword
    
    var body: some View {
        VStack {
            VStack (spacing: 10) {
                AsyncImage(url: places.photoURL) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 300)
                        .frame(height: 300)
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                } placeholder: {
                    ProgressView()
                        .frame(width: 50,height: 50)
                }
                
                
                HStack {
                    
                    Text(String(format: "%.1f", places.rating))
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.gray)
                    Text("⭐")
                        .font(.system(size: 12, weight: .bold))
                    Text("|")
                        .foregroundStyle(.gray)
                    
                    Text(selectedKeyword.icon)
                        .font(.system(size: 12, weight: .light))
                    Text(selectedKeyword.title)
                        .font(.system(size: 12, weight: .light))
                        .foregroundStyle(.gray)
                    Button(action: {
            
                    }, label: {
                        Text("Go to maps")
                            .font(.system(size:10, weight: .bold))
                            .foregroundStyle(.white)
                        Image(systemName:"map")
                            .font(.system(size:10, weight: .bold))
                            .foregroundStyle(.white)
                    })
                    .frame(width: 100, height: 30)
                    .background(.black.opacity(0.9))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    Spacer()
                }
                .padding(.horizontal, 60)
                
                HStack {
                    Text(places.name)
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                }
                .padding(.horizontal, 60)
                .frame(maxWidth: .infinity)
                
                HStack {
                    Text(places.address)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.gray)
                    Spacer()
                }
                .padding(.horizontal, 60)
                .frame(maxWidth: .infinity)
            
            }
            // other content...
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}

#Preview {
    SheetItemView(places: .mock, selectedKeyword: .cafe)
}


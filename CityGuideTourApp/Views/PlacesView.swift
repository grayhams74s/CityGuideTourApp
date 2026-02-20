//
//  ContentView.swift
//  CityTour
//
//


import SwiftUI

struct PlacesView: View {
    
    @StateObject private var viewModel = PlacesViewsModel()
    
    private var HorizontalList: some View {
        ScrollView(.horizontal){
            LazyHStack (spacing: 5) {
                ForEach(Keyword.allCases){ keyword in
                    Button(action: {
                        viewModel.selectedKeyword = keyword
                        viewModel.refreshPlaces()
                    }, label: {
                        HStack {
                        Text(keyword.title)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(viewModel.selectedKeyword == keyword ? Color.black : Color.secondary)
                            Text(keyword.icon)
                            if viewModel.loadingState {
                                if viewModel.selectedKeyword == keyword {
                                    ProgressView()
                                }
                            }
                        }
                        .padding(.horizontal, 18)
                    })
                }
            }
            .frame(height: 50)
        }
        .scrollIndicators(.hidden)
    }
    
    
    
    var body: some View {
            VStack {
                HorizontalList
                List(viewModel.places, id: \.id) { place in
                    Button {
                        viewModel.selectedPlace = place
                    } label: {
                        HStack {
                            AsyncImage(url: place.photoURL) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 90, height: 90)
                                    .clipped()
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                            } placeholder: {
                                ProgressView()
                                    .frame(width: 50,height: 50)
                            }
                            
                            VStack (alignment: .leading, spacing: 6) {
                                Text(place.name)
                                HStack{
                                    Text(String(format: "%.1f", place.rating))
                                        .font(.system(size: 13, weight: .bold))
                                    Text("⭐")
                                        .font(.system(size: 13, weight: .bold))
                                    
                                }
                                Text(place.address)
                                    .font(.system(size: 12))
                                    .foregroundStyle(.gray)
                                
                            }
                            
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden) // hides the automatic background
                .background(Color.white)
                Spacer()
            }
            .sheet(item: $viewModel.selectedPlace) { place in
                SheetItemView(places: place, selectedKeyword: viewModel.selectedKeyword)
                            .presentationDetents([.medium, .medium])
                    }
            .alert(viewModel.alertTitle, isPresented: $viewModel.alertShow) {
                Button("Ok", action: {
                    viewModel.alertShow = false
                })
            } message: {
                Text(viewModel.alertMessage)
            }
        
        .background(.white)
        
    }
}

#Preview {
    PlacesView()
}

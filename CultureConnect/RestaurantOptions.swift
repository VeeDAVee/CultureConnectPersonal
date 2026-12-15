//
//  RestaurantOptions.swift
//  MyApp
//
//  Created by Da'Veeda Fitih-Turner on 12/3/26.
//

import SwiftUI

struct RestaurantOptions: View {
   
    @Environment(\.colorScheme) var colorScheme
    let cuisine: Cuisine

    private var restaurants: [Restaurant] {
        Restaurant.allRestaurants.filter { $0.cuisine == cuisine.name }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(cuisine.name)
                .font(.largeTitle)

            Text("Pick a spot to explore in Detroit.")
                .padding(.bottom, 12)

            if restaurants.isEmpty {
                Text("Story still in the making!")
                    .foregroundStyle(colorScheme == .light ? .black : .white)
                Spacer()
            } else {
                ScrollView(.vertical) {
                    VStack {
                        ForEach(restaurants, id: \.self) { restaurant in
                            NavigationLink {
                                StoryView(restaurant: restaurant)
                            } label: {
                                RestaurantTile(restaurant: restaurant)
                            }
                        }
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    NavigationStack {
        RestaurantOptions(cuisine: Cuisine(name: "Seafood", assetName: "seafood", subtitle: ""))
    }
}

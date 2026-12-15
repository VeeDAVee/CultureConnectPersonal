//
//  RestaurantTile.swift
//  MyApp
//
//  Created by Da'Veeda Fitih-Turner on 12/1/26.
//

import SwiftUI

struct RestaurantTile: View {
    @State var restaurant: Restaurant
    @State var subtitle: String = ""
    @Environment(\.colorScheme) var colorScheme

    
    
    var body: some View {
        
        ZStack(alignment:.leading){
            
            
            RoundedRectangle(cornerRadius: 16)
                .stroke(.primary, lineWidth: 3)
                .frame(width: 380, height: 120)
            
            
            
            HStack(){
                Image(restaurant.assetName)
                    .resizable()
                    .frame(width: 110, height: 110)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal, 4)

                VStack(alignment: .leading){
                    Text(restaurant.name)
                        .font(.title2)
                        .foregroundStyle(Color(colorScheme == .light ? .black : .white))
                    
                    Text(restaurant.subtitle)
                    .foregroundStyle(Color(colorScheme == .light ? .black : .white))
                    .font(.title3)

                    Text(restaurant.miles)
                        .font(.title3)

                }
                .padding(12)

            }
        }
    }
}
#Preview {
    RestaurantTile(restaurant: Restaurant(name: "Lafayette Coney Island", assetName: "LC", subtitle: "American", miles: "0.4 miles away", cuisine: "American"))
}

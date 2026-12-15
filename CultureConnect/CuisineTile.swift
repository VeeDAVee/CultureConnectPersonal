//
//  CuisineTile.swift
//  MyApp
//
//  Created by Da'Veeda Fitih-Turner on 12/3/26.
//
import SwiftUI

struct CuisineTile: View {
    @State var cuisine: Cuisine
    @State var subtitle: String = ""
    @Environment(\.colorScheme) var colorScheme

    //Hi
    var body: some View {
        
        ZStack(alignment:.leading){
            
            RoundedRectangle(cornerRadius: 16)
                .stroke(.primary, lineWidth: 2)
                .frame(width: 380, height: 120)
            
            
            
            HStack(){
                Image(cuisine.assetName)
                    .resizable()
                    .frame(width: 110, height: 110)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal, 5)

                VStack(alignment: .leading){
                    Text(cuisine.name)
                        .font(.title2)
                        .foregroundStyle(colorScheme == .light ? .black : .white)
                    
                    Text(cuisine.subtitle)
                    .foregroundStyle(Color(colorScheme == .light ? .black : .white))
                    .font(.title3)

                

                }
                .padding(12)

            }
        }
    }
}
#Preview {
    CuisineTile(cuisine: Cuisine(name: "Seafood", assetName: "seafood", subtitle: "This is info on the food item itself"))
}


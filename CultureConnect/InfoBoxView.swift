//
//  InfoBoxView.swift
//  CultureConnect
//
//  Created by Da'Veeda Fitih-Turner on 12/10/26.
//
import Foundation
import SwiftUI

struct InfoBoxView: View {
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        ZStack {
            Color((colorScheme == .light ? .white : .black))

            VStack(spacing: 0) {
                Link(destination: URL(string: "https://maps.app.goo.gl/Fyiy7XBKboZq3oiA8")!) {
                    InfoBox(icon: "location.north.circle.fill",
                            circleColor: .red,
                            iconColor: .white,
                            title: "Location",
                            subtitle: "Get directions in Maps")
                }

                Divider()
                    .overlay(Color.gray)
                    .padding(.leading, 72)

                
                Link(destination: URL(string: "tel:3135676837")!) {
                    InfoBox(icon: "phone",
                            circleColor: .gray,
                            iconColor: .white,
                            title: "Phone Number",
                            subtitle: "(313) 567-0142")
                }

                Divider()
                    .overlay(Color.gray)
                    .padding(.leading, 72)

                Button {
                    print("Menu tapped")
                } label: {
                    InfoBox(icon: "menucard",
                            circleColor:             Color((colorScheme == .light ? .black : .white))
,
                            iconColor:             Color((colorScheme == .light ? .white : .black))
,
                            title: "Menu",
                            subtitle: "View the full menu")
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .overlay(
                RoundedRectangle(cornerRadius: 32)
                    .stroke(Color.gray.opacity(0.7), lineWidth: 3)
            )
            .padding()
        }
    }
}

#Preview {
    InfoBoxView()
}

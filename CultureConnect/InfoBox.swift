//
//  InfoBox.swift
//  CultureConnect
//
//  Created by Da'Veeda Fitih-Turner on 12/10/26.
//

import SwiftUI

struct InfoBox: View {
    @Environment(\.colorScheme) var colorScheme

    let icon: String
    let circleColor: Color
    let iconColor: Color
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            // The circle with the icon
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(iconColor)
                .frame(width: 56, height: 56)
                .background(circleColor)
                .clipShape(Circle())

            // The two lines of text
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
            }

            Spacer()

            // The arrow on the right
            Image(systemName: "chevron.right")
        }
        .foregroundStyle(Color(colorScheme == .light ? .black : .white))
        .padding(.vertical, 12)
    }
}

#Preview {
    InfoBox(icon: "location.north.circle.fill", circleColor: .red, iconColor: .secondary, title: "Location", subtitle: "Get Directions in Map")
}

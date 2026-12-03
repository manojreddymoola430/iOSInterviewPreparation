//
//  RMDetailedView.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/2/26.
//

import SwiftUI

struct RMDetailedView: View {
    
    var character:RMCharacter
    
    var body: some View {
        VStack(spacing: 20) {

            RMAsyncImageView(url: character.image, isKFImage: true)
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 10) {
                Text(character.name)
                    .font(.title)
                Text(character.status)
                    .font(.title3)
                Text(character.species)
                    .font(.title3)
                Text(character.gender)
                    .font(.title3)
                Text(character.location.name)
                    .font(.title3)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Spacer(minLength: 20)
        }
        .padding()
    }
}

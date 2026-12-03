//
//  RMCellView.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/1/26.
//

import SwiftUI

struct RMCellView: View {
    
    let character:RMCharacter
    
    private let imageSize: CGFloat = 100
    
    var body: some View
    {
        HStack() {
            RMAsyncImageView(url: character.image, isKFImage: true)
                    .frame(width: imageSize, height: imageSize)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .scaledToFill()
                VStack(alignment: .leading, spacing: 10)
                {
                    Text(character.name)
                        .font(.headline)
                    Text(character.status)
                        .font(.subheadline)
                    Text(character.location.name)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal,8)
            }
            
    }
    
    
}

#Preview("Rick Sanchez") {
    RMCellView(character: .preview)
}


#if DEBUG
extension RMCharacter {

    static let preview = RMCharacter(
        id: 1,
        name: "Rick Sanchez",
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: Origin(name: "Earth (C-137)", url: ""),
        location: Location(name: "Citadel of Ricks", url: ""),
        image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episode: [],
        url: "",
        created: ""
    )

    static let previewLongName = RMCharacter(
        id: 2,
        name: "The President of the United States",
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: Origin(name: "Earth", url: ""),
        location: Location(name: "A very long location name for testing", url: ""),
        image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
        episode: [],
        url: "",
        created: ""
    )
}
#endif

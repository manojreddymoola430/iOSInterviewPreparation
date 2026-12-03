//
//  RMListViewswift.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/1/26.
//
import SwiftUI

struct RMListView: View {
    
    @StateObject private var rmListVM = RMListViewModel()
    
    var body: some View {
        NavigationStack{
            showListAndErrorView()
                .searchable(text: $rmListVM.searchedText, placement: .automatic, prompt: "Search character with a name...")
                .task {
                    await rmListVM.getListOfCharacters()
                }
                .navigationDestination(for: RMCharacter.self) { character in
                    RMDetailedView(character: character)
                }
        }
        
    }
    
    @ViewBuilder
    func showListAndErrorView() -> some View {
        if rmListVM.showError {
            VStack {
                Text(rmListVM.errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            let charArray = rmListVM.searchedText.isEmpty ? rmListVM.charactersList : rmListVM.filteredCharactersList
            List(charArray, id: \.id) { character in
                NavigationLink(value: character) {
                    RMCellView(character: character)
                }
            }
            .listRowSpacing(5)
        }
    }
}

#Preview {
    RMListView()
}

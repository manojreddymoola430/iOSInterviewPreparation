//
//  RMListViewModel.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/1/26.
//

import Foundation
import SwiftUI
import Combine

final class RMListViewModel: ObservableObject
{
    @Published var charactersList = [RMCharacter]()
    @Published var filteredCharactersList = [RMCharacter]()
    @Published var showError = false
    let rmCharListRepository:RMCharacterProtocol
    @Published var searchedText = ""
    @Published var errorMessage = ""
    private var cancellables = Set<AnyCancellable>()
    
    init(charactersListRepository:RMCharListRepository = RMCharListRepository()) {
        self.rmCharListRepository = charactersListRepository
        addSubscriber()
    }
    
    private func addSubscriber()
    {
        $searchedText
            .dropFirst()
            .debounce(for: 0.3, scheduler: DispatchQueue.main)
            .sink { [weak self] searchText in
                Task
                {
                    await self?.getFilteredCharactersListwith(name: searchText)
                }
            }.store(in: &cancellables)

    }
    
    @MainActor
    func getListOfCharacters() async
    {
        do{
            let charactersList = try await rmCharListRepository.getListOfCharacters()
            self.charactersList = charactersList
            showError = false
        }catch(let error)
        {
            errorMessage = error.localizedDescription
            showError = true
        }
    }
    
    @MainActor
    func getFilteredCharactersListwith(name:String) async
    {
        do{
            let filteredList = try await rmCharListRepository.getFilteredListOfCharacters(name: name)
            filteredCharactersList = filteredList
            showError = false
        }catch(let error)
        {
            errorMessage = error.localizedDescription
            showError = true
        }
    }
    
}

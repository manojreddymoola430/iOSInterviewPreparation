//
//  RMCharListRepository.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/1/26.
//
protocol RMCharacterProtocol {
    func getListOfCharacters() async throws -> [RMCharacter]
    func getFilteredListOfCharacters(name:String) async throws -> [RMCharacter]
}


struct RMCharListRepository: RMCharacterProtocol {
    let charUrl = "https://rickandmortyapi.com/api/character"
    let networkManager:NetworkManagerProtocol = NetworkManager()
    //Implement fetching list of Characters in Rick and Morty
    func getListOfCharacters() async throws -> [RMCharacter] {
        let response:RMCharacterRawResult = try await networkManager.fetch(url: charUrl)
        return response.results
    }
    
//    https://rickandmortyapi.com/api/character/?name=rick&status=alive
    
    func getFilteredListOfCharacters(name:String) async throws -> [RMCharacter]
    {
        let filterURL = "https://rickandmortyapi.com/api/character/?name=\(name)"
        let response:RMCharacterRawResult = try await networkManager.fetch(url: filterURL)
        return response.results
    }

}

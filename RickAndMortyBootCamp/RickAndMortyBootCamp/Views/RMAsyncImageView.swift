//
//  RMAsyncImageView.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/2/26.
//

import SwiftUI
import Kingfisher

struct RMAsyncImageView: View {
    var url:String
    @State private var isLoading = true
    @State private var hasFailed = false
    var isKFImage:Bool = false
    
    
    var body: some View {
        imageDecider()
    }
    
    @ViewBuilder
    func imageDecider() -> some View {
        if isKFImage {
            showKFImage()
        }else
        {
            showAsyncImage()
        }
    }
    
    @ViewBuilder
    func showKFImage() -> some View
    {
        if hasFailed {
            Image(systemName: "exclamationmark.triangle")
        } else {
            KFImage.url(URL(string: url))
                .placeholder({ progress in
                    ProgressView()
                })
                .onFailure({ failure in
                    isLoading = false
                    hasFailed = true
                })
                .onSuccess({ result in
                    isLoading = false
                    hasFailed = false
                })
                .resizable()
                .scaledToFit()
        }
    }
    
    func showAsyncImage() -> some View
    {
        AsyncImage(url: URL(string: url)) { phase in
            
            switch phase {
            case .empty:
                ProgressView()
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
            case .failure(_):
                Image(systemName: "photo")
            @unknown default:
                Image(systemName: "photo")
            }
        }
        
    }
}

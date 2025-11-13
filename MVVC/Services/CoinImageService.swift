//
//  CoinImageService.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import Foundation
import Combine
import SwiftUI

class CoinImageService {
    
    @Published var coinImage: UIImage? = nil
    
    private var imageSubscription: AnyCancellable?
    private let fileManager = LocalFileManger.instance
    private let coin: CoinModel
    private let foldername = "coin_images"
    private let imageName: String
    
    init(coin: CoinModel) {
        self.coin = coin
        self.imageName = coin.id
        getCoinImage()
    }
    
    private func getCoinImage() {
        if let savedImg = fileManager.getImage(imageName: coin.id, folderName: foldername) {
            self.coinImage = savedImg
            print("Retrieve image from File Manger")
        } else {
            downloadCoinImage()
        }
    }
    
    private func downloadCoinImage() {
        guard let url = URL(string: coin.image) else { return }
        print("getCoinImage")
        
        imageSubscription = NetworkingManger.download(url: url)
            .tryMap { data -> UIImage in
                if let image = UIImage(data: data) {
                    return image
                } else {
                    throw URLError(.cannotDecodeContentData)
                }
            }
            .sink(
                receiveCompletion: NetworkingManger.handleCompletion,
                receiveValue: { [weak self] image in
                    guard let self = self else { return }
                    self.coinImage = image
                    self.imageSubscription?.cancel()
                    self.fileManager.saveImage(image: image, folderName: self.foldername, imageName: self.imageName)
                }
            )
    }
}

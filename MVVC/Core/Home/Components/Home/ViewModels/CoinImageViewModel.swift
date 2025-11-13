//
//  CoinImageViewModel.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import Foundation
import Combine
import SwiftUI

class CoinImageViewModel: ObservableObject {
    
    @Published var coinImage: UIImage?=nil
    @Published var isLoading:Bool = false

    
    private let dataservice:CoinImageService
    private let coin:CoinModel
    private var subscription = Set<AnyCancellable>()
    
    init(coin:CoinModel){
        self.coin = coin
        self.dataservice = CoinImageService(coin: coin)
        self.addSubscribers()
    }
    
    private func addSubscribers() {
        //get the return data in dataservice.coninImage
        dataservice.$coinImage
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                },
                receiveValue: { [weak self] image in
                    
                    self?.coinImage = image
                }
            )
            .store(in: &subscription)
    }
}

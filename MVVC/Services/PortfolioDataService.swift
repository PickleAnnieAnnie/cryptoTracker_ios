//
//  PortfolioDataService.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import Foundation
import CoreData
import Combine

class PortfolioDataService{
    
    private let container:NSPersistentContainer
    private let containerName:String = "PortfolioContainer"
    private let entityName:String = "PortfolioEntity"
    
    @Published var savedPortfolios:[PortfolioEntity] = []
    
    init(){
        container = NSPersistentContainer(name:containerName)
        container.loadPersistentStores {
            (description, error) in
            if let error = error {
                print("Error loading persistent store: \(error)")
            }
        }
        getPortfolioContext()
    }
    
    func updatePortfolio(coin:CoinModel,amount:Double){
        
        if let entity = savedPortfolios.first(where:{$0.coinID == coin.id}){
            
            if amount>0{
                update(entity: entity, amount: amount)
            }else{
                
                delete(entity: entity)
            }
        }
        else {
            add(coin: coin, amount: amount)
        }
            
            /*
        if let entity = savedPortfolios.first(where: { (savedEntity) -> Bool in
            return savedEntity.coinID == coin.id
             
        }){
            
        }
             */
        
    }
    
    private func getPortfolioContext() {
        let request = NSFetchRequest<PortfolioEntity>(entityName: entityName)
        do{
            savedPortfolios = try container.viewContext.fetch(request)
        } catch let error {
            print("Error fetching data: \(error)")
        }
    }
    
    private func add(coin:CoinModel,amount:Double){
        print("add Coin")
        let entity = PortfolioEntity(context:container.viewContext)
        
        entity.coinID = coin.id
        entity.amount = amount
        applyChanges()
        
    }
    
    private func update(entity: PortfolioEntity,amount:Double){
        entity.amount = amount
        applyChanges()
    }
    
    private func delete(entity: PortfolioEntity){
        container.viewContext.delete(entity)
        applyChanges()
    }
    
    private func save(){
        do{
            try container.viewContext.save()
        } catch let error {
            print("Error saving data: \(error)")
        }
        
    }
    
    private func applyChanges(){
        save()
        getPortfolioContext()
    }
}

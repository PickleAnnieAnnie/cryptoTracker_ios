//
//  LocalFileManger.swift
//  MVVC
//
//  Created by Annie on 9/11/2025.
//

import Foundation
import SwiftUI

class LocalFileManger{
    
    static let instance = LocalFileManger()
    private init(){
        
    }
    func saveImage(image: UIImage , folderName:String , imageName:String){
        
        var _ = createFolderIfNeeded(folderName: folderName)
        
        guard
            let data = image.pngData(),
            let url = getURLForImage(imageName: imageName, folderName: folderName)
            else {return}
        
        do {
            try data.write(to:url)
        } catch let error{
            print("error saving image \(imageName) \(error)")
        }
    }
    
    func getImage(imageName:String , folderName:String)->UIImage?{
       
        guard
            let url = getURLForImage(imageName: imageName, folderName: folderName),
            FileManager.default.fileExists(atPath:url.path) else{
            return nil
        }
        
        return UIImage(contentsOfFile: url.path)
        
    }
    
    private func createFolderIfNeeded(folderName:String)->Bool{
        
        guard let url = getURLForFolder(folderName: folderName) else { return false }
        
        if !FileManager.default.fileExists(atPath: url.path){
            do {
                try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true, attributes: nil)
                return true
            } catch {
                print("error creating folder.FolderName : \(folderName) \(error)")
                return false
            }
        }
        return true
        
        
    }
    
    private func getURLForFolder(folderName:String)->URL?{
        
        guard let url = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first else {return nil}
        
        // append folder name
        return url.appendingPathComponent(folderName)
        
    }
    
    private func getURLForImage(imageName:String ,folderName:String)->URL?{
        
        guard let folderURL = getURLForFolder(folderName:folderName) else{
            return nil
        }
        return folderURL.appendingPathComponent(imageName + ".png")
    }
}

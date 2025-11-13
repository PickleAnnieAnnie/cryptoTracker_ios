//
//  DetailView.swift
//  MVVC
//
//  Created by Annie on 11/11/2025.
//

import SwiftUI

struct DetailLoadingView:View{
    @Binding var coin:CoinModel?
   
    
    var body: some View {
        
        ZStack{
            if let coin = coin {
                DetailView(coin:coin)
            }
        }
    }
}

struct DetailView: View {
    
    @StateObject var vm:DetailViewModel
    @State private var showFullDescription:Bool = false
    
    private let column:[GridItem] =
    [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    private let spacing:CGFloat = 30
    
    
    init(coin:CoinModel) {
        
        // why
        _vm = StateObject(wrappedValue: DetailViewModel(coin:coin))
        
    }
    
    var body: some View {
        
        ScrollView{
            VStack (spacing:20){
                ChartView(coin:vm.coin)
                    .padding(.vertical)
                
                Divider()
                
                
                overView
                description
              
                
                LazyVGrid(
                    columns:column,
                    alignment:.leading,
                    spacing: spacing,
                    pinnedViews: [],
                    content:{
                        
                        let arry = vm.overviewStatistic
                        ForEach(arry) {
                            stat in
                            StatisticView(stat: stat)
                        }
                        
                    }
                )
                
                additionalTitle
                
                LazyVGrid(
                    columns:column,
                    alignment:.leading,
                    spacing: spacing,
                    pinnedViews: [],
                    content:{
                        ForEach(vm.additionalStatistic) {
                            stat in
                            StatisticView(stat: stat)
                        }
                    }
                )
                websiteSection
              
                    
                
                
                
                
            }.navigationTitle(vm.coin.name)
                .toolbar{
                    ToolbarItem(placement:.navigationBarTrailing){
                        imageCoin
                    }
                }
            
        }
    }

}

extension DetailView {
    
    private var overView : some View{
        HStack{
            Text("Overview")
                .font(.title)
                .bold()
                .foregroundStyle(Color.black)
                .frame(maxWidth:.infinity, alignment: .leading)
            
        }.padding()

    }
    
    private var imageCoin : some View{
        HStack{
            Text(vm.coin.symbol.uppercased())
                .font(.headline)
                .foregroundColor(Color.gray)
            CoinImageView(coin:vm.coin).frame(width:30, height:30)
        }
    }
    private var additionalTitle: some View{
        HStack{
            Text("Additional Details")
                .font(.title)
                .bold()
                .foregroundStyle(Color.black)
                .frame(maxWidth:.infinity, alignment: .leading)
                .padding()
            
        }
    }
    private var description: some View{
        VStack{
            ZStack{
                if let coinDescription = vm.desccription,

                coinDescription.isEmpty == false
                {
                    VStack{
                        Text(coinDescription)
                            .padding()
                            .lineLimit(showFullDescription ? nil:3)
                        Button(action: {
                            withAnimation(.easeInOut){
                                showFullDescription.toggle()
                            }
                        }, label: {Text(showFullDescription ? "less": "Read More")
                                .font(.caption)
                                .bold(true)
                                .padding(.vertical,4)})

                    }.frame(alignment: .leading)
                }
                
                
            }
        }
        
    }
    
    private var websiteSection: some View{
        ZStack{
            if let website = vm.websiteURL
            {
                Link("website",destination:website)
            }
            
            if let redditString = vm.socialMedia
            {
                Link("website",destination: redditString)
            }
        }
        .accentColor(Color.blue)
        .padding(.leading,10)
        .frame(maxWidth:.infinity, alignment: .leading)
    }
}

struct DetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            DetailLoadingView(coin: .constant(dev.coin))
        }
    }
    
}

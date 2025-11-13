//
//  ChartView.swift
//  MVVC
//
//  Created by Annie on 12/11/2025.
//

import SwiftUI

struct ChartView: View {
    
    private let data: [Double]
    private let minY: Double
    private let maxY: Double
    private var lineColor :Color = .blue
    private let startingDate :Date
    private let endingDate :Date
    
    @State private var percentage:CGFloat = 0
    
    init(coin: CoinModel) {
        data = coin.sparklineIn7D?.price ?? []
        minY = data.min() ?? 0
        maxY = data.max() ?? 0
        
        let priceChange = (data.last ?? 0) - (data.first ?? 0)
        lineColor = priceChange>0 ? Color.green : Color.red
        
        endingDate = Date(coinGeckoString:coin.lastUpdated ?? "")
        startingDate = endingDate.addingTimeInterval(-7*24*60*60)
      
    }
    
    var body: some View {
        VStack{
            chart.frame(height:200)
                .background(chartBg)
                .overlay(chartXaxis.padding(.horizontal,4),alignment:.leading)
            chartYaxis.padding(.horizontal,4)
        }
        .font(.caption)
        .foregroundStyle(Color(.label))
        .onAppear{
            DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
                withAnimation(.linear(duration:2.0)){
                    percentage = 1.0
                }
            }
        }
    }
}


/*
 // Normalize y values to fit height
 let minY = data.min() ?? 0
 let maxY = data.max() ?? 1
 let range = max(maxY - minY, .leastNonzeroMagnitude)
 
 func yPosition(for value: Double) -> CGFloat {
     // Flip Y so higher values are higher visually
     let normalized = (value - minY) / range
     return height * (1 - CGFloat(normalized))
 }
 
 // Move to first point
 path.move(to: CGPoint(x: 0, y: yPosition(for: data[0])))
 */

struct ChartView_Previews: PreviewProvider {
    static var previews: some View {
        ChartView(coin: dev.coin)
    }
}

extension ChartView{
    
    private var chartYaxis:some View{
        HStack{
            Text(endingDate.asShortDateString())
            Spacer()
            Text(startingDate.asShortDateString())
        }
    }
    private var chartXaxis:some View{
        VStack(){
            Text(maxY.formattedWithAbbreviations())
            Spacer()
            Text(((maxY+minY)/2).formattedWithAbbreviations())
            Spacer()
            Text(minY.formattedWithAbbreviations())
            Spacer()
        }
    }
    
    private var chartBg:some View{
        VStack{
            Divider()
            Spacer()
            Divider()
            Spacer()
            Divider()
        }
    }
    
    private var chart: some View{
        GeometryReader { geometry in
            Path { path in
                //guard !data.isEmpty else { return }
                let width = geometry.size.width
                let height = geometry.size.height
                for index in data.indices {
                    
                    print(index,width,height,data.count)
                    
                    let xPosition = width / CGFloat(data.count) * CGFloat(index + 1)
                    let yAxis = maxY-minY
                    let yPosition = (1-CGFloat((data[index] - minY)/yAxis)) * height
                    
                    if index == 0 {
                        path.move(to: CGPoint(x: xPosition, y: yPosition))
                    } else {
                        path.addLine(to: CGPoint(x: xPosition, y: yPosition))
                    }
                }
            }
            .trim(from: 0, to: percentage)
            .stroke(lineColor,style:StrokeStyle(lineWidth: 2, lineCap: .round,lineJoin: .round))
            .shadow(color: lineColor, radius:10, x:0.0 ,y:20.0)
            .shadow(color: lineColor.opacity(0.5), radius:10, x:0.0 ,y:20.0)
            .shadow(color: lineColor.opacity(0.2), radius:10, x:0.0 ,y:30.0)
            .shadow(color: lineColor.opacity(0.1), radius:10, x:0.0 ,y:40.0)
            
        }.background(Color.clear)
    }
}

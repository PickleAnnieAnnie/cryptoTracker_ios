//
//  StatisticView.swift
//  MVVC
//
//  Created by Annie on 10/11/2025.
//

import SwiftUI

struct StatisticView: View {
    
    let stat : StatisticModel
    
    var body: some View {
        VStack(alignment:.leading, spacing: 4){
            Text(stat.title)
                .font(.caption)
            Text(stat.value)
                .font(.headline)
            HStack(spacing: 4) {
                if let change = stat.percentageChange {
                    SwiftUI.Image(systemName: "triangle.fill")
                        .font(.caption2)
                        .foregroundColor(change >= 0 ? .green : .red)
                        .rotationEffect(Angle(degrees: change >= 0 ? 0 : 180))
                    
                    Text(formattedChange(change))
                        .font(.caption)
                        .bold()
                        .foregroundColor(change >= 0 ? .green : .red)
                } else {
                    Text("N/A")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }.padding(.leading, 20)
    }
    
    private func formattedChange(_ value: Double) -> String {
        // Show sign and percent with 2 decimal places, e.g. "+1.23%"
        let sign = value >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.2f", value))%"
    }
}

#Preview {
    StatisticView(stat: StatisticModel(title:"Title", value: "Value", percentageChange: -1.0))
}

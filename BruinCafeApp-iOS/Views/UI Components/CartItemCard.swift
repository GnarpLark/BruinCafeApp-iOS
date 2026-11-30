//
//  CartItemCard.swift
//  BruinCafeApp-iOS
//
//  Created by Mack on 10/1/26.
//

import SwiftUI

struct CartItemCard: View {
    let item: MenuItem
    let quantity: Int
    let onAdd: () -> Void
    var onRemove: () -> Void = {}
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Color.gray.opacity(0.3)
                Text("Img")
                    .font(.caption)
                    .bold()
                    .foregroundColor(Color("BrandBlue"))
            }
            .frame(width: 60, height: 60)
            .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                    .foregroundColor(Color("BrandBlue"))
                
                if let unwrappedDescription = item.description as? String {
                    Text(unwrappedDescription)
                        .font(.caption)
                        .foregroundColor(.secondary)
                } else {
                    Text("No description provided.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Text("No price included.")
                    .font(.subheadline)
                    .bold()
                    .foregroundColor(Color("BrandBlue"))
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                Text("Qty: \(quantity)")
                    .font(.subheadline)
                    .bold()
                
                HStack(spacing: 6) {
                    Button(action: onRemove) {
                        Text("-")
                            .font(.headline)
                            .bold()
                            .frame(width:28, height: 28)
                            .background(Color.red.opacity(0.8))
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }
                    
                    Button(action: onAdd) {
                        Text("+")
                            .font(.headline)
                            .bold()
                            .frame(width:28, height: 28)
                            .background(Color.red.opacity(0.8))
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }
                }
            }
        }
        .padding()
        .background(Color("CardBackground"))
        .cornerRadius(12)
    }
}
/*
#Preview {
    CartItemCard(name: "Pepperoni Roll", description: "Fresh backed roll", price: "$4.00", quantity: 5, onAdd: {}, onRemove: {})
}
*/

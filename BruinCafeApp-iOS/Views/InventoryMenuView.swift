//
//  MenuView.swift
//  BruinCafeApp-iOS
//
//  Created by David on 9/30/26.
//

import SwiftUI

struct InventoryMenuView: View {
    @Environment(CafeStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 12) {
            MinimalHeaderBar(cartButtonDisabled: false)
            
            Text("\(store.selectedLocation.displayName) Menu")
                .font(.title2)
                .bold()
                .foregroundColor(Color("BrandBlue"))
            
            /*ScrollView {
                VStack(spacing: 15) {
                    ForEach(store.inventory) { item in
                        let availableStock = item.quantityOnHand
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.itemId)
                                    .font(.headline)
                                    .foregroundColor(Color("BrandBlue"))
                                
                                /*Text(item.description)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                
                                Text(item.price)
                                    .font(.subheadline)
                                    .bold()
                                */
                                Text("In Stock: \(availableStock)")
                                    .font(.footnote)
                                    .foregroundColor(availableStock > 0 ? Color("BrandGreen") : .red)
                                    .bold()
                            }
                            
                            Spacer()

                        }
                    }
                }
            }*/
        }
    }
}

#Preview {
    InventoryMenuView()
}

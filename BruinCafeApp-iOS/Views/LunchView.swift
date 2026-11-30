//
//  LunchView.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/29/26.
//

import SwiftUI

struct LunchView: View {
    var currentDayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter.string(from: Date())
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Test")
        }
    }
}

#Preview {
    LunchView()
}

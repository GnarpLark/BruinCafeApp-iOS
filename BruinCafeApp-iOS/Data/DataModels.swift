//
//  DataModels.swift
//  BruinCafeApp-iOS
//
//  Created by Eli Feaster on 11/19/26.
//

import Foundation

// MARK :- Database Mapping

struct LocationMapper: Codable {
    let id: String
    let displayName: String
    let subtitle: String?
    let sortOrder: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case displayName = "display_name"
        case subtitle = "subtitle"
        case sortOrder = "sort_order"
    }
}

struct MealPeriodMapper: Codable {
    let name: String
    let label: String
    let startTime: String
    let endTime: String
    
    enum CodingKeys: String, CodingKey {
        case name = "name"
        case label = "label"
        case startTime = "start_time"
        case endTime = "end_time"
    }
}

struct MenuItemMapper: Codable {
    let id: String
    let locationId: String
    let mealPeriod: String
    let name: String
    let description: String?
    let course: String
    let menuDate: String?
    let dayOfWeek: String?
    let isClosed: Bool
    let closedMessage: String?
    let sortOrder: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case locationId = "location_id"
        case mealPeriod = "meal_period"
        case name
        case description
        case course
        case menuDate = "menu_date"
        case dayOfWeek = "day_of_week"
        case isClosed = "is_closed"
        case closedMessage = "closed_message"
        case sortOrder = "sort_order"
    }
}

struct InventoryMapper: Codable {
    let itemId: String
    let quantityOnHand: Int
    let lowStockThreshold: Int
    
    enum CodingKeys: String, CodingKey {
        case itemId = "item_id"
        case quantityOnHand = "quantity_on_hand"
        case lowStockThreshold = "low_stock_threshold"
    }
}

struct SpecialItemMapper: Codable {
    let id: String
    let locationId: String
    let kind: String
    let holidayName: String?
    let name: String
    let description: String
    let course: String
    let madeToOrder: Bool
    let activeFrom: String?
    let activeUntil: String?
    let sortOrder: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case locationId = "location_id"
        case kind
        case holidayName = "holiday_name"
        case name
        case description
        case course
        case madeToOrder = "made_to_order"
        case activeFrom = "active_from"
        case activeUntil = "active_until"
        case sortOrder = "sort_order"
    }
}

// MARK :- Serialized Objects (from database mapping models)

struct Location: Identifiable {
    let id: String
    let displayName: String
    let subtitle: String
}

struct MealPeriod: Identifiable {
    let id: String
    let label: String
    let startTime: Date
    let endTime: Date
}

struct Item: Identifiable, Hashable {
    let id: String
    let location: Location
    let mealPeriod: MealPeriod
    let name: String
    let description: String
    let course: String
    let menuDate: Date
    var quantity: Int
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(self.id)
    }
    
    static func ==(lhs: Item, rhs: Item) -> Bool {
        return lhs.id == rhs.id
    }
}

struct SpecialItem: Identifiable {
    let id: String
    let location: Location
    let kind: String
    let holidayName: String
    let name: String
    let description: String
    let course: String
    let madeToOrder: Bool
    let activeFrom: Date
    let activeUntil: Date
}

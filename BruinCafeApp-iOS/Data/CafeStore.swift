//
//  CafeStore.swift
//  BruinCafeApp-iOS
//
//  Created by Eli Feaster on 11/19/26.
//

import Foundation

// Stores the raw data objects retrieved from the database
struct MappingStore {
    let locations: [LocationMapper]
    let mealPeriods: [MealPeriodMapper]
    let menuItems: [MenuItemMapper]
    let inventory: [InventoryMapper]
    let specialItems: [SpecialItemMapper]
}

@Observable
class CafeStore {
    private(set) public var mappingValues: MappingStore = MappingStore(
        locations: [],
        mealPeriods: [],
        menuItems: [],
        inventory: [],
        specialItems: []
    )
    
    private(set) var locations: [Location] = []
    private(set) var mealPeriods: [MealPeriod] = []
    public var inventory: [Item] = []
    
    //private(set) var lunchMenu: [Item] = []
    private(set) var cafeMenu: [SpecialItem] = []
    private(set) var holidayMenu: [SpecialItem] = []
    
    // Retrieved from persistant storage
    public var rewardPunches: Int
    
    public var selectedLocation: Location = Location(
        id: "",
        displayName: "You shouldn't be seeing this...",
        subtitle: "Default LOL"
    )
    
    public var cart: [Item : Int] = [:]
    
    private(set) public var isLoading: Bool = false
    private(set) public var isLoadedSuccesfully: Bool = false
    public var isLocationSelected: Bool = false
    
    private let api = SupabaseApi()
    
    public init() {
        // Will fetch `rewardPunches` from persistant storage
        self.rewardPunches = 0
    }
    
    @MainActor
    func refreshData() async {
        self.isLoading = true
        do {
            // Fetch everything in parallel
            async let locations = api.fetchLocations()
            async let mealPeriods = api.fetchMealPeriods()
            async let menuItems = api.fetchMenuItems()
            async let inventory = api.fetchInventory()
            async let specialItems = api.fetchSpecialItems()
            
            let (
                loadedLocations,
                loadedMealPeriods,
                loadedMenuItems,
                loadedInventory,
                loadedSpecialItems
            ) = try await (
                locations,
                mealPeriods,
                menuItems,
                inventory,
                specialItems
            )
            
            self.mappingValues = MappingStore(
                locations: loadedLocations,
                mealPeriods: loadedMealPeriods,
                menuItems: loadedMenuItems,
                inventory: loadedInventory,
                specialItems: loadedSpecialItems
            )
            
            self.parseMappingValues()
            
                        
            // All data is successfully loaded!
            self.isLoadedSuccesfully = true
            print("All data is successfully loaded!")
        } catch {
            print("Failed to loaded data: \(error)")
        }
        
        self.isLoading = false
    }
    
    private func parseLocations() {
        // Parse Location objects
        for location in self.mappingValues.locations {
            var locationSubtitle: String {
                if let returnValue = location.subtitle as? String {
                    return returnValue
                } else {
                    return ""
                }
            }
            self.locations.append(
                Location(
                    id: location.id,
                    displayName: location.displayName,
                    subtitle: locationSubtitle
                )
            )
        }
    }
    
    private func parseMealPeriods() {
        // Parse MealPeriod objects
        for mealPeriod in self.mappingValues.mealPeriods {
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm:ss"
            formatter.locale = Locale(identifier: "en_US_POSIX")
            
            var startTime: Date {
                if let returnValue = formatter.date(from: mealPeriod.startTime) {
                    return returnValue
                } else {
                    return Date.distantPast
                }
            }
            
            var endTime: Date {
                if let returnValue = formatter.date(from: mealPeriod.startTime) {
                    return returnValue
                } else {
                    return Date.distantPast
                }
            }
            
            self.mealPeriods.append(
                MealPeriod(
                    id: mealPeriod.name,
                    label: mealPeriod.label,
                    startTime: startTime,
                    endTime: endTime
                )
            )
        }
    }
    
    private func parseMenuItems() {
        // Parse MenuItems
        for menuItem in self.mappingValues.menuItems {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            formatter.locale = Locale(identifier: "en_US_POSIX")
            
            var location: Location {
                if let returnValue = self.locations.first(where: { $0.id == menuItem.id }) {
                    return returnValue
                } else {
                    return Location(id: "", displayName: "", subtitle: "")
                }
            }
            
            var mealPeriod: MealPeriod {
                if let returnValue = self.mealPeriods.first(where: { $0.id == menuItem.mealPeriod }) {
                    return returnValue
                } else {
                    return MealPeriod(id: "", label: "", startTime: Date.distantPast, endTime: Date.distantPast)
                }
            }
            
            var description: String {
                if let returnValue = menuItem.description {
                    return returnValue
                } else {
                    return ""
                }
            }
            
            let course: String = menuItem.course.capitalized
            
            var menuDate: Date {
                guard let temp = menuItem.menuDate else {
                    return Date.distantPast
                }
                
                if let returnValue = formatter.date(from: temp) {
                    return returnValue
                } else {
                    return Date.distantPast
                }
            }
            
            self.inventory.append(
                Item(
                    id: menuItem.id,
                    location: location,
                    mealPeriod: mealPeriod,
                    name: menuItem.name,
                    description: description,
                    course: course,
                    menuDate: menuDate,
                    quantity: 0 // Initially zero, will update when parsing the InventoryMappers
                )
            )
        }
    }
    
    private func parseInventory() {
        // Parse quantity for MenuItems
        for invItem in self.mappingValues.inventory {
            var itemIndexToModify: Int? = self.inventory.firstIndex(where: { $0.id == invItem.itemId })
            
            if let itemIndex = itemIndexToModify {
                self.inventory[itemIndex].quantity = invItem.quantityOnHand
            }
        }
    }
    
    private func parseSpecialItems() {
        // Parse Special Items
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        for specialItem in self.mappingValues.specialItems {
            var location: Location {
                if let returnValue = self.locations.first(where: { $0.id == specialItem.locationId }) {
                    return returnValue
                } else {
                    return Location(id: "", displayName: "", subtitle: "")
                }
            }
            
            var holidayName: String {
                if let returnValue = specialItem.holidayName {
                    return returnValue
                } else {
                    return ""
                }
            }
            
            var activeFrom: Date {
                guard let temp: String = specialItem.activeFrom else {
                    return Date.distantPast
                }
                
                if let returnValue = formatter.date(from: temp) {
                    return returnValue
                } else {
                    return Date.distantPast
                }
            }
            
            var activeUntil: Date {
                guard let temp: String = specialItem.activeUntil else {
                    return Date.distantPast
                }
                
                if let returnValue = formatter.date(from: temp) {
                    return returnValue
                } else {
                    return Date.distantPast
                }
            }
            
            let mappedSpecialItem: SpecialItem = SpecialItem(
                id: specialItem.id,
                location: location,
                kind: specialItem.kind,
                holidayName: holidayName,
                name: specialItem.name,
                description: specialItem.description,
                course: specialItem.course,
                madeToOrder: specialItem.madeToOrder,
                activeFrom: activeFrom,
                activeUntil: activeUntil
            )
            
            if specialItem.kind == "cafe" {
                self.cafeMenu.append(mappedSpecialItem)
            } else if specialItem.kind == "holiday" {
                self.holidayMenu.append(mappedSpecialItem)
            }
        }
    }
    
    private func parseMappingValues() {
        self.parseLocations()
        self.parseMealPeriods()
        self.parseMenuItems()
        self.parseInventory()
        self.parseSpecialItems()
    }
    
    private func getMealMenu(for: MealPeriod) {
        
    }
    
    func addToCart(cartItem: Item) {
        if let index = self.inventory.firstIndex(where: { $0.id == cartItem.id }) {
            if self.inventory[index].quantity > 0 {
                self.inventory[index].quantity -= 1
                self.cart[cartItem, default: 0] += 1
            }
        }
    }
    
    func removeFromCount(cartItem: Item) {
        if let index = self.inventory.firstIndex(where: { $0.id == cartItem.id }) {
            self.inventory[index].quantity += 1
            
            if let currentQty = self.cart[cartItem], currentQty > 1 {
                self.cart[cartItem] = currentQty - 1
            } else {
                self.cart.removeValue(forKey: cartItem)
            }
        }
    }
    
    /*func generateWeeklySchedule() -> [MenuRow] {
        let calendar = Calendar.current
        let today = Date()
        
        guard let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today)) else {
            return []
        }
        
        var schedule: [MenuRow] = []
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = TimeZone(identifier: "America/New_York")
        
        // Loop exactly 7 times (once for each day of the week)
        for dayOffset in 0..<7 {
            if let dateForThisDay = calendar.date(byAdding: .day, value: dayOffset, to: startOfWeek) {
                let dayName = dateForThisDay.formatted(.dateTime.weekday(.wide))
                
                let itemsForThisDay = self.staticValues.menuItems.filter {
                    if
                    //calendar.isDate($0.menuDate inSameDayAs: dateForThisDay)
                }
                
                
            }
        }
    }*/
    
    /*func getDailyMenu(for cafeLocation: CafeLocation?, at time: Date) -> DayMenu {
        guard let location = cafeLocation as? CafeLocation else {
            return DayMenu(dayOfWeek: "", date: "", isClosed: true, closedMessage: "[ERROR]", items: [])
        }
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = TimeZone(identifier: "America/New_York")
        
        let dayFormatter = DateFormatter()
        dayFormatter.dateFormat = "EEEE"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = TimeZone(identifier: "America/New_York")
        
        let dayOfWeek = dayFormatter.string(from: time)
        let date = dateFormatter.string(from: time)
        
        var menuItems: [MenuItem] = []
        var isClosed: Bool = false
        var closedMessage: String?
        
        for item in self.staticValues.menuItems {
            let unwrappedDate: String = item.menuDate ?? ""
            
            if item.isClosed {
                isClosed = true
                closedMessage = item.closedMessage ?? nil
            }
            
            guard let itemDate = dateFormatter.date(from: unwrappedDate) else {
                print("Date failed to parse for item: \(item.itemId)")
                continue
            }
            
            if item.dayOfWeek == dayOfWeek {
                if item.locationId == location.id {
                    menuItems.append(item)
                }
            }
        }
        
        return DayMenu(dayOfWeek: dayOfWeek, date: date, isClosed: isClosed, closedMessage: closedMessage, items: menuItems)
    }*/
}

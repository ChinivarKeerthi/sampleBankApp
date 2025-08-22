//  Copyright (c) 2022 Commonwealth Bank. All rights reserved.

import Foundation

// MARK: - AccountDetail
//AccountDetail(
struct AccountDetail: Decodable {
    let account: Account
    let transactions: [Transaction]
    let pending: [Transaction]
    let atms: [ATM]
    
    enum CodingKeys: CodingKey {
        case account
        case transactions
        case pending
        case atms
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(Account.self, forKey: .account)
        self.transactions = try container.decode([Transaction].self, forKey: .transactions)
        self.pending = try container.decode([Transaction].self, forKey: .pending)
        self.atms = try container.decode([ATM].self, forKey: .atms)
    }
}

// MARK: - Account
struct Account: Decodable {
    let accountName: String
    let accountNumber: String
    let available: Double
    let balance: Double
    
    
    enum CodingKeys: CodingKey {
        case accountName
        case accountNumber
        case available
        case balance
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountName = try container.decode(String.self, forKey: .accountName)
        self.accountNumber = try container.decode(String.self, forKey: .accountNumber)
        self.available = try container.decode(Double.self, forKey: .available)
        self.balance = try container.decode(Double.self, forKey: .balance)
    }
}

// MARK: - ATM
struct ATM: Decodable {
    let id: String
    let name: String
    let address: String
    let location: Location
    
    enum CodingKeys: CodingKey {
        case id
        case name
        case address
        case location
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.address = try container.decode(String.self, forKey: .address)
        self.location = try container.decode(Location.self, forKey: .location)
    }
}

// MARK: - Location
struct Location: Decodable {
    let lat: Double
    let lng: Double
    
    enum CodingKeys: CodingKey {
        case lat
        case lng
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.lat = try container.decode(Double.self, forKey: .lat)
        self.lng = try container.decode(Double.self, forKey: .lng)
    }
}

// MARK: - Pending
struct Transaction: Decodable {
    let id: String
    let description: String
    let effectiveDate: Date?
    let amount: Double
    let atmId: String?
    var isPending: Bool = false
    
    enum CodingKeys: CodingKey {
        case id
        case description
        case effectiveDate
        case amount
        case atmId
        case isPending
    }
    
    init(id: String, description: String, effectiveDate: Date?, amount: Double, atmId: String?, isPending: Bool) {
        self.id = id
        self.description = description
        self.effectiveDate = effectiveDate
        self.amount = amount
        self.atmId = atmId
        self.isPending = isPending
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.description = try container.decode(String.self, forKey: .description)
        
        let dateString = try container.decode(String.self, forKey: .effectiveDate)
            let formatter = DateFormatter.for(format: "dd/MM/yyyy")
            if let date = formatter.date(from: dateString) {
                effectiveDate = date
            } else {
                throw DecodingError.dataCorruptedError(forKey: .effectiveDate,
                      in: container,
                      debugDescription: "Date string does not match format expected by formatter.")
            }
        
        self.amount = try container.decode(Double.self, forKey: .amount)
        self.atmId = try container.decodeIfPresent(String.self, forKey: .atmId)
        self.isPending = try container.decodeIfPresent(Bool.self, forKey: .isPending) ?? false
    }
}


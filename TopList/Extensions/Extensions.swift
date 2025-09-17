//
//  Extensions.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import SwiftUI

extension String: @retroactive Identifiable {
    public var id: String { self }
}

extension Binding where Value == String? {
    func onNone(_ defaultValue: String) -> Binding<String> {
        return Binding<String>(
            get: { self.wrappedValue ?? defaultValue },
            set: { self.wrappedValue = $0 }
        )
    }
}

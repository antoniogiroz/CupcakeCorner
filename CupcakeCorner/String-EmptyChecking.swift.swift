//
//  String-EmptyChecking.swift.swift
//  CupcakeCorner
//
//  Created by Antonio Giroz on 30/10/25.
//

import Foundation

extension String {
    var isReallyEmpty: Bool {
        self.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

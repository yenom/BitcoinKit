//
//  BitcoinAddressValidator.swift
//  BitcoinKit
//
//  Created by Marta Nowak on 01/11/2025.
//

import Foundation

/// Simple utility to validate a Bitcoin address format before sending transactions.
public struct BitcoinAddressValidator {

    /// Checks if given string is a valid Base58 Bitcoin address.
    public static func isValid(_ address: String) -> Bool {
        let pattern = "^[13][a-km-zA-HJ-NP-Z1-9]{25,34}$"
        let regex = try? NSRegularExpression(pattern: pattern)
        let range = NSRange(location: 0, length: address.utf16.count)
        return regex?.firstMatch(in: address, options: [], range: range) != nil
    }
}

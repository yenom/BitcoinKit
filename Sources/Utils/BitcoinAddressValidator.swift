//
//  BitcoinAddressValidator.swift
//  BitcoinKit
//
//  Created by Contributor on 2025-10-09.
//

import Foundation

/// Simple validator for Bitcoin and Bitcoin Cash address formats.
/// It checks basic structure and prefix validity before performing more complex operations.
public struct BitcoinAddressValidator {
    
    public static func isValid(_ address: String) -> Bool {
        // Common prefixes for BTC and BCH addresses
        let btcPrefixes = ["1", "3", "bc1"]
        let bchPrefixes = ["bitcoincash:", "q", "p"]
        
        // Reject empty or too short strings
        guard address.count > 20 else { return false }
        
        // Check known prefixes
        if btcPrefixes.contains(where: { address.lowercased().hasPrefix($0) }) ||
            bchPrefixes.contains(where: { address.lowercased().hasPrefix($0) }) {
            return true
        }
        return false
    }
}

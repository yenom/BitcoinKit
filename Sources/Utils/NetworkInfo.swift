//
//  NetworkInfo.swift
//  BitcoinKit
//
//  Created by Marta on 18/10/2025.
//

import Foundation

/// A lightweight helper to check and print basic network configuration.
/// Useful for debugging when switching between mainnet and testnet environments.
public struct NetworkInfo {

    public static func printNetworkDetails(network: String) {
        let uppercased = network.uppercased()
        print("🪙 BitcoinKit running on network: \(uppercased)")
    }

    public static func isMainnet(_ network: String) -> Bool {
        return network.lowercased().contains("main")
    }
}

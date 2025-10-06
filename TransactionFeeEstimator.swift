//
//  TransactionFeeEstimator.swift
//  BitcoinKit
//
//  Example helper for estimating transaction fees in BitcoinKit.
//

import Foundation
import BitcoinKit

/// A simple utility to estimate transaction fee based on byte size
/// and a given satoshis-per-byte rate.
public struct TransactionFeeEstimator {

    /// Estimate transaction fee
    /// - Parameters:
    ///   - byteSize: Estimated transaction size in bytes
    ///   - rate: Fee rate in satoshis per byte (default: 10 sat/B)
    /// - Returns: Total estimated fee in satoshis
    public static func estimateFee(byteSize: Int, rate: Int = 10) -> Int {
        return byteSize * rate
    }

    /// Suggest a fee level based on network congestion (dummy logic)
    /// You can extend this to fetch real data from an API like mempool.space
    public static func suggestedRate(level: String) -> Int {
        switch level.lowercased() {
        case "fast":
            return 25
        case "medium":
            return 10
        default:
            return 5
        }
    }
}

// Example usage
let fastFee = TransactionFeeEstimator.estimateFee(byteSize: 225, rate: TransactionFeeEstimator.suggestedRate(level: "fast"))
print("Estimated fast transaction fee: \(fastFee) satoshis")

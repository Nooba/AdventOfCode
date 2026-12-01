//
//  day1_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

func day1_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day1_2026_input").getLines()
    let ids = lines.map { Int($0)! }
    let buckets = ids.reduce(into: [Int:Int]()) { partialResult, id in
        partialResult[id] = (partialResult[id] ?? 0) + 1
    }
    let sorted = buckets.sorted { leftTuple, rightTuple in
        let (_, leftValue) = leftTuple
        let (_, rightValue) = rightTuple
        return rightValue < leftValue
    }
    return sorted.prefix(3).map { $0.key }.reduce(1, *)
}

// MARK: - Part B

func day1_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day1_2026_input").getLines()
    let ids = lines.map { Int($0)! }
    let buckets = ids.reduce(into: [Int:Int]()) { partialResult, id in
        partialResult[id] = (partialResult[id] ?? 0) + 1
    }
    let sorted = buckets.sorted { leftTuple, rightTuple in
        let (_, leftValue) = leftTuple
        let (_, rightValue) = rightTuple
        return rightValue > leftValue
    }
    return sorted.prefix(3).map { $0.key }.reduce(1, *)
}

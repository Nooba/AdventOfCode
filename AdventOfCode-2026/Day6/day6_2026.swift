//
//  day6_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

private class Cell {
    let value: Int
    let connected: [Cell]

    init(value: Int, connected: [Cell]) {
        self.value = value
        self.connected = connected
    }
}

private class Grid {
    var hash: [Int: [Int]] = [:]

    init(input: [String]) {
        input.forEach { line in
            let compos = line.components(separatedBy: "-")
            let left = Int(compos[0])!
            let right = compos[1]
            let rightCompos = right.components(separatedBy: ",").map { Int($0)! }
            var existingLeft = hash[left] ?? []
            existingLeft.append(contentsOf: rightCompos)
            hash[left] = existingLeft
            rightCompos.forEach { rightCompo in
                var existingRight = hash[rightCompo] ?? []
                existingRight.append(left)
                hash[rightCompo] = existingRight
            }
        }
    }


    func removeBorder() -> Bool {
        var copy = [Int:[Int]]()
        hash.forEach { (key: Int, value: [Int]) in
            guard value.count == 4 else {
                return
            }
            copy[key] = value
        }
        var secondCopy = [Int:[Int]]()
        let copyKeys = copy.keys
        copy.forEach { (key: Int, value: [Int]) in
            secondCopy[key] = value.filter(copyKeys.contains(_:))
        }
        hash = secondCopy
        return secondCopy.keys.count > 1
    }

    func findCenter() -> Int {
        while removeBorder() {
            print(hash)
        }
        return hash.keys.first!
    }
}

func day6_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day6_2026_input").getLines()
    return Grid(input: lines).findCenter()
}

// MARK: - Part B

func day6_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day6_2026_input").getLines()
    _ = lines
    return 0
}

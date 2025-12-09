//
//  day1_2025.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 02/12/2025.
//

import Foundation

func day9_2025_A() throws -> Int {
    let lines = try FileReader(filename: "day9_2025_input").getLines()
    let tiles = lines.map { line in
        let components = line.components(separatedBy: ",")
        let x = Int(components[0])
        let y = Int(components[1])
        return (x!, y!)
    }
    var areas = [Int]()
    for i in 0..<tiles.count {
        for j in i..<tiles.count {
            let cornerA = tiles[i]
            let cornerB = tiles[j]
            let length = abs(cornerA.0 - cornerB.0 + 1)
            let width = abs(cornerA.1 - cornerB.1 + 1)
            areas.append(length * width)
        }
    }
    return areas.sorted().lazy.reversed().first!
}

// MARK: - Part B

func day9_2025_B() throws -> Int {
    return -1
}

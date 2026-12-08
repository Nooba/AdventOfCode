//
//  day6_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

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
//        var iterations = 1
        while removeBorder() {
//            print(hash)
//            iterations += 1
        }
//        print(iterations)
        return hash.keys.first!
    }
}

func day6_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day6_2026_input").getLines()
    return Grid(input: lines).findCenter()
}

// MARK: - Part B

// 20 Iterations. Grid is 41x41


private class Cell: CustomDebugStringConvertible {
    var value: Int

    init(value: Int) {
        self.value = value
    }

    var debugDescription: String {
        return "\(value)"
    }
}

private enum Direction: CaseIterable {
    case top
    case topLeft
    case left
    case downLeft
    case down
    case downRight
    case right
    case topRight
}

private class Map {
    let rows: [[Int]]

    var maxX: Int {
        rows.map { $0.count }.max() ?? 0
    }

    var maxY: Int {
        return rows.count
    }

    subscript(x: Int, y: Int) -> Int? {
        return rows[safe: y]?[safe: x].map { $0 }
    }

    subscript(tuple: (x: Int, y: Int)) -> Int? {
        self[tuple.x, tuple.y]
    }

    func newPosition(from position: (Int, Int), direction: Direction) -> (Int, Int) {
        switch direction {
        case .top:
            return (position.0, position.1 - 1)
        case .topLeft:
            return (position.0 - 1, position.1 - 1)
        case .left:
            return (position.0 - 1, position.1)
        case .downLeft:
            return (position.0 - 1, position.1 + 1)
        case .down:
            return (position.0, position.1 + 1)
        case .downRight:
            return (position.0 + 1, position.1 + 1)
        case .right:
            return (position.0 + 1, position.1)
        case .topRight:
            return (position.0 + 1, position.1 - 1)
        }
    }

    init(grid: Grid, totalSize: Int) {
        let gridHash = grid.hash
        var usedValues = Set<Int>()
        let corner = (gridHash.first { (key: Int, value: [Int]) in
            value.count == 2
        })!.key
        var finishedRows: [[Int]] = []
        var nextStart = corner
        while finishedRows.count < totalSize {
            var row = [nextStart]
            usedValues.insert(nextStart)
            var forbiddenValues = Set<Int>()
            var next = nextStart
            while row.count < totalSize {
                let nextInRow = (gridHash[next]?.first {
                    guard !usedValues.contains($0) && !forbiddenValues.contains($0) else {
                        return false
                    }
                    let neighbors = gridHash[$0] ?? []
                    if let above = finishedRows.last?[row.count], !neighbors.contains(above) {
                        return false
                    }
                    let unusedNeighbors = neighbors.filter { !usedValues.contains($0) }
                    guard unusedNeighbors.count <= 2 else {
                        return false
                    }
                    let isConnectedToForbiddenValues = !forbiddenValues.isDisjoint(with: gridHash[$0] ?? [])
                    guard !isConnectedToForbiddenValues else { return false }
                    let validNeighbors = neighbors.filter {
                        !usedValues.contains($0)
                        && !forbiddenValues.contains($0)
                        && forbiddenValues.isDisjoint(with: gridHash[$0] ?? [])
                    }
                    if (usedValues.count == ((totalSize * totalSize) - 1)) {
                        return validNeighbors.isEmpty
                    }
                    let valid = validNeighbors.count <= 2 && validNeighbors.count > 0
                    if valid {
                        return true
                    }
                    return false
                })!
                let leftOvers = gridHash[next]?.filter { $0 != nextInRow } ?? []
                forbiddenValues.formUnion(leftOvers)
                row.append(nextInRow)
                usedValues.insert(nextInRow)
                print("row: \(row), forbidden: \(forbiddenValues), used: \(usedValues)")
                next = nextInRow
            }
            finishedRows.append(row)
            forbiddenValues.removeAll(keepingCapacity: true)
            nextStart = (gridHash[row.first!]?.first { !usedValues.contains($0) }) ?? -1
        }

        rows = finishedRows
    }

}

func day6_2026_B() throws -> Int {
//    let lines = try FileReader(filename: "day6_2026_input").getLines()
//    let grid = Grid(input: lines)
//    let map = Map(grid: grid, totalSize: 41)
    let lines = try FileReader(filename: "day6_2026_input").getLines()
    let grid = Grid(input: lines)
    let map = Map(grid: grid, totalSize: 41)
    (0..<map.maxX).forEach { x in
        (0..<map.maxY).forEach { y in
            if map[x, y] == 2026 {
                print("2026: \(x), \(y)")
            }
            if map[x, y] == 1 {
                print("1: \(x), \(y)")
            }
            if map[x, y] == 2 {
                print("2: \(x), \(y)")
            }
            if map[x, y] == 3 {
                print("3: \(x), \(y)")
            }
        }
    }
//    2: 9, 7
//    2026: 14, 27
//    1: 27, 36
//    3: 36, 31


//    The light with ID 1 goes at coordinates 47,30.
//    The light with ID 2 goes at coordinates 29,59.
//    The light with ID 3 goes at coordinates 56,35.

// Need vertical flip of the first values

    // 2026 vs 1 == -13 + 9
    // Solution -> 34, 39
    return 0
}

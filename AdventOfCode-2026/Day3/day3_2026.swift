//
//  day3_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

private enum Value: String {
    case tree = "#"
    case empty = "."
}

private class Cell: CustomDebugStringConvertible {
    var value: Value

    init(value: String) {
        self.value = Value(rawValue: value)!
    }

    var debugDescription: String {
        return "\(value.rawValue)"
    }
}

private class Map {
    let rows: [[Cell]]

    init(rows: [[Cell]]) {
        self.rows = rows
    }

    var maxX: Int {
        rows.map { $0.count }.max() ?? 0
    }

    var maxY: Int {
        return rows.count
    }

    subscript(x: Int, y: Int) -> Cell? {
        return rows[safe: y]?[safe: x].map { $0 }
    }

    subscript(tuple: (x: Int, y: Int)) -> Cell? {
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

private func parseLines(_ lines: [String]) -> Map {
    let rows = lines.map { line in
        line.map { cell in
            let string = String(cell)
            return Cell(value: string)
        }
    }
    return Map(rows: rows)
}

func day3_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day3_2026_input").getLines()
    let map = parseLines(lines)
    var result = 0
    for i in 0..<map.maxX {
        for j in 0..<map.maxY {
            guard let cell = map[i, j],
                  cell.value == .tree else {
                continue
            }
            ((i+1)..<map.maxX).forEach { iIndex in
                guard map[iIndex, j]?.value == .tree else { return }
                let delta = iIndex - i
                guard map[i, j + delta]?.value == .tree else { return }
                guard map[i + delta, j + delta]?.value == .tree else { return }
                result += 1
            }
        }
    }
    return result
}

// MARK: - Part B

func day3_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day3_2026_input").getLines()
    let map = parseLines(lines)
    var result = 0
    for j in 0..<map.maxY {
        for i in 0..<map.maxX {
            guard let cell = map[i, j],
                  cell.value == .tree else {
                continue
            }
            (j..<map.maxY).forEach { jIndex in
                (i..<map.maxX).forEach { iIndex in
                    guard map[iIndex, jIndex]?.value == .tree else { return }
                    let iDelta = iIndex - i
                    let jDelta = jIndex - j
                    guard iDelta > 0 else { return }
                    let bottomLeftX = i - jDelta
                    let bottomLeftY = j + iDelta
                    let bottomRightX = i + iDelta - jDelta
                    let bottomRightY = j + iDelta + jDelta
                    guard map[bottomLeftX, bottomLeftY]?.value == .tree else { return }
                    guard map[bottomRightX, bottomRightY]?.value == .tree else { return }
//                    print("-----------------")
//                    print("topLeft: \(i), \(j)")
//                    print("topRight: \(iIndex), \(jIndex)")
//                    print("bottomLeft: \(bottomLeftX), \(bottomLeftY)")
//                    print("bottomRight: \(bottomRightX), \(bottomRightY)")
                    result += 1
                }
            }
        }
    }
    return result
}

//
//  day2_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

private enum Waypoint: String {
    case red = "r"
    case orange = "o"
    case yellow = "y"
    case green = "g"
    case blue = "b"
    case violet = "v"

    var next: Self {
        return switch self {
        case .red:
                .orange
        case .orange:
                .yellow
        case .yellow:
                .green
        case .green:
                .blue
        case .blue:
                .violet
        case .violet:
                .red
        }
    }

    var index: Int {
        return switch self {
        case .red:
            1
        case .orange:
            2
        case .yellow:
            3
        case .green:
            4
        case .blue:
            5
        case .violet:
            6
        }
    }

    static func distanceBetween(left: Waypoint, right: Waypoint) -> Int {
        guard left != right else { return 6 }
        var distance = (right.index - left.index) % 6
        while distance < 0 {
            distance += 6
        }
        return distance
    }
}

private class Robot {
    let instruction: [Waypoint]
    var waypoint = Waypoint.red
    var distance = 0
    var index = 0

    init(instruction: String) {
        self.instruction = instruction.map { Waypoint(rawValue: (String($0)))! }
    }

    func process() -> Int {
        distance = instruction.reduce(into: 0, { partialResult, next in
            let newDistance = Waypoint.distanceBetween(left: waypoint, right: next)
//            print("Travelling from \(waypoint.rawValue) to \(next.rawValue), adding \(newDistance)")
            partialResult += newDistance
            waypoint = next
        })
        return distance
    }
}

func day2_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day2_2026_input").getLines()
    return Robot(instruction: lines.first!).process()
}

// MARK: - Part B

func day2_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day2_2026_input").getLines()
    _ = lines
    return 0
}

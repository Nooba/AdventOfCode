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
    var instruction: [Waypoint]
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

private extension Waypoint {
    var previous: Self {
        return switch self {
        case .red:
                .violet
        case .orange:
                .red
        case .yellow:
                .orange
        case .green:
                .yellow
        case .blue:
                .green
        case .violet:
                .blue
        }
    }

}

private extension Robot {

    func sortedInstructionDistance() -> Int {
        let buckets = instruction.reduce(into: [Waypoint: Int]()) { partialResult, next in
            partialResult[next] = (partialResult[next] ?? 0) + 1
        }
        var stopper = false
        var current = Waypoint.red
        var next = Waypoint.red
        var distance = 0
//        print("Distance: \(distance)")
        while !stopper {
//            print("current: \(current), next: \(next)")
            if current == next {
                var bucketValue = ((buckets[next] ?? 1) - 1)
                if next == .red {
                    bucketValue += 1
                }
                distance += Waypoint.distanceBetween(left: current, right: next) * bucketValue
                next = next.previous
//                if buckets[next] == nil {
//                    next = next.previous
                if next == .red {
                    stopper = true
                }
//                }
//                print("Distance: \(distance)")
            } else {
                if buckets[next] != nil {
                    distance += Waypoint.distanceBetween(left: current, right: next)
                    current = next
//                    print("Current becomes: \(next)")
                } else {
                    next = next.previous
                    if next == .red {
                        stopper = true
                    }
                }
//                print("Distance: \(distance)")
            }
        }
        return distance
    }
}

func day2_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day2_2026_input").getLines()
    return Robot(instruction: lines.first!).sortedInstructionDistance()
}


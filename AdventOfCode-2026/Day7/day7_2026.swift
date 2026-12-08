//
//  day7_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

private enum Instruction {
    case absolutePosition(Int, Int)
    case relativePosition(Int, Int, String)
    case between(String, String)

    var solved: Bool {
        switch self {
        case .absolutePosition(let int, let int2):
            true
        case .relativePosition(let int, let int2, let string):
            false
        case .between(let string, let string2):
            false
        }
    }

    func position(with booklet: [String: Instruction]) -> (Int, Int) {
        switch self {
        case .absolutePosition(let int, let int2):
            return (int, int2)
        case .relativePosition(let int, let int2, let string):
            let (x, y) = booklet[string]!.position(with: booklet)
            return (x + int, y + int2)
        case .between(let string, let string2):
            let left = booklet[string]!.position(with: booklet)
            let right = booklet[string2]!.position(with: booklet)
            return ((left.0 + right.0) / 2, (left.1 + right.1) / 2)
        }
    }
}

func day7_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day7_2026_input").getLines()
    let booklet = try lines.reduce(into: [String: Instruction]()) { partialResult, line in
        let id = String(line.prefix(while: { $0 != " " }))

        let absolute = try parseRegexpIfMatching(line, capturePattern: #"^.* is at (-?\d+),(-?\d+)$"#) { groups in
            Instruction.absolutePosition(Int(groups[0])!, Int(groups[1])!)
        }
        let relative = try parseRegexpIfMatching(line, capturePattern: #"^.* is ([+-]\d+),([+-]\d+) from (\w+)$"#) { groups in
            Instruction.relativePosition(Int(groups[0])!, Int(groups[1])!, groups[2])
        }
        let between = try parseRegexpIfMatching(line, capturePattern: #"^.* is between (\w+) and (\w+)$"#) { groups in
            Instruction.between(groups[0], groups[1])
        }

        guard let instruction = absolute ?? relative ?? between else {
            throw AoCError.wrongFormat
        }
        partialResult[id] = instruction
    }
    print(booklet["SHOVEL"]!.position(with: booklet))
    return 0
}

// MARK: - Part B

func day7_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day7_2026_input").getLines()
    _ = lines
    return 0
}

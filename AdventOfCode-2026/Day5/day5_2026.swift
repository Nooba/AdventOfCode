//
//  day5_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation
import Algorithms

private enum Instruction: CustomDebugStringConvertible {
    case append(Int)
    case multiply(Int)
    case divide(Int)
    case replace(Int, Int)
    case octal
    case backspace

    var debugDescription: String {
        return switch self {
        case .append(let int):
            "append \(int)"
        case .multiply(let int):
            "multiply \(int)"
        case .divide(let int):
            "divide \(int)"
        case .replace(let int, let int2):
            "replace \(int) with \(int2)"
        case .octal:
            "octal"
        case .backspace:
            "backspace"
        }
    }

    static func create(from string: String) -> Instruction {
        try! parseRegexp(string, capturePattern: #"\[(.*)\]"#) { groups in
            guard groups.count == 1 else {
                assertionFailure()
            }
            let group = groups[0]
            switch group {
            case "oct":
                return .octal
            case "bksp":
                return .backspace
            default:
                if group.hasPrefix("*") {
                    return .multiply(Int(group.dropFirst())!)
                } else if group.hasPrefix("/") {
                    return .divide(Int(group.dropFirst())!)
                } else {
                    let components = group.components(separatedBy: "->")
                    if components.count > 1 {
                        return .replace(Int(components[0])!, Int(components[1])!)
                    } else {
                        return .append(Int(group)!)
                    }
                }
            }
        }
    }

    var canStartPermutation: Bool {
        return switch self {
        case .append(let int):
            true
        case .multiply, .divide, .octal, .backspace:
            false
        case .replace(let int, let int2):
            int == 0
        }
    }
}

private class Permutation {
    let instruction1: Instruction
    let instruction2: Instruction?
    let instruction3: Instruction?

    var resultMemoization: Int? = nil

    init(instruction1: Instruction, instruction2: Instruction?, instruction3: Instruction?) {
        guard instruction1.canStartPermutation else {
            assertionFailure()
        }
        self.instruction1 = instruction1
        self.instruction2 = instruction2
        self.instruction3 = instruction3
    }

    var result: Int {
        if let memo = resultMemoization {
            return memo
        }
        guard instruction1.canStartPermutation else {
            assertionFailure()
            return 0
        }
        var value = 0
        [instruction1, instruction2, instruction3].forEach { instruction in
            switch instruction {
            case .append(let int):
                value = value * 10 + int
            case .multiply(let int):
                value *= int
            case .divide(let int):
                value /= int
            case .replace(let int, let int2):
                let string = "\(value)".replacingOccurrences(of: "\(int)", with: "\(int2)")
                value = Int(string)!
            case .octal:
                value = Int(String(value, radix: 8))!
            case .backspace:
                value /= 10
            case nil:
                break
            }
        }
        return value
    }
}

func day5_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day5_2026_input").getLines()
    let allButtons = lines.first!.components(separatedBy: .whitespaces).map { Instruction.create(from: $0) }
    let tripled = allButtons + allButtons + allButtons
    let permutationsResults = tripled.permutations(ofCount: 1...3).compactMap { perm -> Int? in
        let firstInstruction = perm[0]
        guard firstInstruction.canStartPermutation else { return nil }
        return Permutation(instruction1: firstInstruction, instruction2: perm[safe: 1], instruction3: perm[safe: 2]).result
    }
    let set = Set(permutationsResults)
    print(set)
    return set.reduce(0, +)
}

// MARK: - Part B

func day5_2026_B() throws -> Int {
    let lines = try FileReader(filename: "day5_2026_input").getLines()
    _ = lines
    return 0
}

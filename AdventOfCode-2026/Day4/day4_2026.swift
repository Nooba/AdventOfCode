//
//  day4_2026.swift
//  AdventOfCode
//
//  Created by Edouard Siegel on 01/12/2026.
//

import Foundation

func day4_2026_A() throws -> Int {
    let lines = try FileReader(filename: "day4_2026_input").getLines()
    return lines.reduce(into: 0) { partialResult, line in
        let lineResult = processLine(string: line)
        print("line: \(line), result: \(lineResult)")
        partialResult += lineResult
    }
}

private func processLine(string: String) -> Int {
    let length = string.count
    let found = (1...length).first { currentStep in
        let potentialMatch = String(string.prefix(currentStep))
        return match(tester: potentialMatch, with: string)
    }
    return found!
}

//private extension String {
//    subscript(safe offset: Int) -> Character? {
//        guard offset >= 0,
//              let index = self.index(startIndex, offsetBy: offset, limitedBy: index(before: endIndex)) else {
//            return nil
//        }
//        return self[index]
//    }
//}
//

private func match(tester: String, with order: String) -> Bool {
    var localTester = tester
    let testerCount = localTester.count
    var match = true
    for i in (0..<order.count) {
        guard match else { break }
        let testerIndex = i % testerCount
        let index = localTester.index(localTester.startIndex, offsetBy: testerIndex)
        let testerChar = localTester[index]
        let orderChar = order[order.index(order.startIndex, offsetBy: i)]
        if testerChar == "?" {
            localTester.replaceSubrange(index...index, with: String(orderChar))
            continue
        } else if testerChar != orderChar && orderChar != "?" {
            match = false
            break
        }
    }
    return match
}

// MARK: - Part B

func day4_2026_B() throws -> Int {
    let singleLine = try FileReader(filename: "day4_2026_input").getLines().reduce("", +)
    let lineResult = processLine(string: singleLine)
    print("line: \(singleLine), result: \(lineResult)")
    return lineResult
}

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
            let width = abs(cornerA.0 - cornerB.0 + 1)
            let height = abs(cornerA.1 - cornerB.1 + 1)
            areas.append(width * height)
        }
    }
    return areas.sorted().lazy.reversed().first!
}

// MARK: - Part B

private struct Tile {
    let x: Int
    let y: Int

    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    init(string: String) {
        let components = string.components(separatedBy: ",")
        let x = Int(components[0])
        let y = Int(components[1])
        self.x = x!
        self.y = y!
    }

    func rectangleSize(with other: Tile) -> Int {
        let width = abs(x - other.x + 1)
        let height = abs(y - other.y + 1)
        return width * height
    }
}

func day9_2025_B() throws -> Int {
    let lines = try FileReader(filename: "day9_2025_example").getLines()
    let tiles = lines.map { Tile(string: $0) }
    var areas = [Int]()
    for i in 0..<tiles.count {
        for j in i..<tiles.count {
            // For each pairs, we need sides to never go "inside" the expected rectangle
            // Follow the path while ensuring we don’t go in, until we are at the expected corner coordinate
            // Do so for both corners that aren’t the red tiles
            let cornerA = tiles[i]
            let cornerC = tiles[j]
            var widthToBIsValid = true
            var BIsAttained = false
            var nextTileIndex = (i+1) % tiles.count
            while widthToBIsValid && !BIsAttained {
                let nextTile = tiles[nextTileIndex]
                if cornerA.y < cornerC.y, nextTile.y > cornerA.y {
                    widthToBIsValid = false
                } else if cornerA.y > cornerC.y, nextTile.y < cornerA.y {
                    widthToBIsValid = false
                } else if cornerA.y == cornerC.y, nextTile.y != cornerA.y {
                    widthToBIsValid = false
                } else if cornerA.x < cornerC.x, nextTile.x >= cornerC.x {
                    BIsAttained = true
                } else if cornerA.x > cornerC.x, nextTile.x <= cornerC.x {
                    BIsAttained = true
                } else if cornerA.x == cornerC.x, nextTile.x == cornerC.x {
                    BIsAttained = true
                }
                nextTileIndex = (nextTileIndex + 1) % tiles.count
            }
            guard widthToBIsValid else {
                continue
            }

            var heightToCIsValid = true
            var CIsAttained = false
            let cornerB = Tile(x: cornerC.x, y: cornerA.y)
            while heightToCIsValid && !CIsAttained {
                let nextTile = tiles[nextTileIndex]
                if cornerA.x < cornerC.x, nextTile.x > cornerB.x {
                    heightToCIsValid = false
                } else if cornerA.x > cornerC.x, nextTile.x < cornerB.x {
                    heightToCIsValid = false
                } else if cornerA.x == cornerC.x, nextTile.x != cornerB.x {
                    heightToCIsValid = false
                } else if cornerA.y < cornerC.y, nextTile.y >= cornerC.y {
                    CIsAttained = true
                } else if cornerA.y > cornerC.y, nextTile.y <= cornerC.y {
                    CIsAttained = true
                } else if cornerA.y == cornerC.y, nextTile.y == cornerC.y {
                    CIsAttained = true
                }
                nextTileIndex = (nextTileIndex + 1) % tiles.count
            }
            guard heightToCIsValid else {
                continue
            }

            var widthToDIsValid = true
            var DIsAttained = false
            while widthToDIsValid && !DIsAttained {
                let nextTile = tiles[nextTileIndex]
                if cornerA.y < cornerC.y, nextTile.y < cornerC.y {
                    widthToDIsValid = false
                } else if cornerA.y > cornerC.y, nextTile.y > cornerC.y {
                    widthToDIsValid = false
                } else if cornerA.y == cornerC.y, nextTile.y != cornerC.y {
                    widthToDIsValid = false
                } else if cornerA.x < cornerC.x, nextTile.x <= cornerA.x {
                    DIsAttained = true
                } else if cornerA.x > cornerC.x, nextTile.x >= cornerA.x {
                    DIsAttained = true
                } else if cornerA.x == cornerC.x, nextTile.x == cornerA.x {
                    DIsAttained = true
                }
                nextTileIndex = (nextTileIndex + 1) % tiles.count
            }
            guard widthToDIsValid else {
                continue
            }

            var heightToAIsValid = true
            var AIsAttained = false
            let cornerD = Tile(x: cornerA.x, y: cornerC.y)
            while heightToAIsValid && !AIsAttained {
                let nextTile = tiles[nextTileIndex]
                if cornerA.x < cornerC.x, nextTile.x > cornerD.x {
                    heightToAIsValid = false
                } else if cornerA.x > cornerC.x, nextTile.x < cornerD.x {
                    heightToAIsValid = false
                } else if cornerA.x == cornerC.x, nextTile.x != cornerD.x {
                    heightToAIsValid = false
                } else if cornerA.y < cornerC.y, nextTile.y <= cornerA.y {
                    AIsAttained = true
                } else if cornerA.y > cornerC.y, nextTile.y >= cornerA.y {
                    AIsAttained = true
                } else if cornerA.y == cornerC.y, nextTile.y == cornerA.y {
                    AIsAttained = true
                }
                nextTileIndex = (nextTileIndex + 1) % tiles.count
            }
            guard heightToAIsValid else {
                continue
            }

            areas.append(cornerA.rectangleSize(with: cornerC))
        }
    }
    print(areas)
    return areas.sorted().lazy.reversed().first!
}

// 113826948: too low

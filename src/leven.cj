package leven4cj

import std.math.*

public func leven(firstString: String, secondString: String, insertCost!: Int64 = 1, deleteCost!: Int64 = 1,
    substituteCost!: Int64 = 1, ignoreCase!: Bool = false): Int64 {
    var first = firstString
    var second = secondString
    if (first == second) {
        return 0
    }
    if (first.isEmpty()) {
        return second.size
    }
    if (second.isEmpty()) {
        return first.size
    }

    if (ignoreCase) {
        first = first.toAsciiLower()
        second = second.toAsciiLower()
    }

    let firstRuneArray = first.toRuneArray()
    let secondRuneArray = second.toRuneArray()
    let dynamicTable = Array(firstRuneArray.size + 1, {_ => Array(secondRuneArray.size + 1, repeat: 0)})

    for (i in 0..=firstRuneArray.size) {
        dynamicTable[i][0] = i
    }
    for (j in 0..=secondRuneArray.size) {
        dynamicTable[0][j] = j
    }

    for (i in 1..=firstRuneArray.size) {
        for (j in 1..=secondRuneArray.size) {
            if (firstRuneArray[i - 1] == secondRuneArray[j - 1]) {
                dynamicTable[i][j] = dynamicTable[i - 1][j - 1]
            } else {
                let insert = dynamicTable[i][j - 1] + insertCost
                let delete = dynamicTable[i - 1][j] + deleteCost
                let substitute = dynamicTable[i - 1][j - 1] + substituteCost

                dynamicTable[i][j] = min(min(insert, delete), substitute)
            }
        }
    }

    return dynamicTable[firstRuneArray.size][secondRuneArray.size]
}

public func leven(firstString: String, secondString: String, supportFloat: Bool, insertCost!: Float64 = 1.0,
    deleteCost!: Float64 = 1.0, substituteCost!: Float64 = 1.0, ignoreCase!: Bool = false): Float64 {
    var first = firstString
    var second = secondString
    if (first == second) {
        return 0.0
    }
    if (first.isEmpty()) {
        return Float64(second.size)
    }
    if (second.isEmpty()) {
        return Float64(first.size)
    }

    if (ignoreCase) {
        first = first.toAsciiLower()
        second = second.toAsciiLower()
    }

    let firstRuneArray = first.toRuneArray()
    let secondRuneArray = second.toRuneArray()
    let dynamicTable = Array(firstRuneArray.size + 1, {_ => Array(secondRuneArray.size + 1, repeat: 0.0)})

    for (i in 0..=firstRuneArray.size) {
        dynamicTable[i][0] = Float64(i)
    }
    for (j in 0..=secondRuneArray.size) {
        dynamicTable[0][j] = Float64(j)
    }

    for (i in 1..=firstRuneArray.size) {
        for (j in 1..=secondRuneArray.size) {
            if (firstRuneArray[i - 1] == secondRuneArray[j - 1]) {
                dynamicTable[i][j] = dynamicTable[i - 1][j - 1]
            } else {
                let insert = dynamicTable[i][j - 1] + insertCost
                let delete = dynamicTable[i - 1][j] + deleteCost
                let substitute = dynamicTable[i - 1][j - 1] + substituteCost

                dynamicTable[i][j] = min(min(insert, delete), substitute)
            }
        }
    }

    return dynamicTable[firstRuneArray.size][secondRuneArray.size]
}

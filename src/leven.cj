package leven4cj

public func leven(firstString: String, secondString: String): Int64 {
    var firstRuneArray = firstString.toRuneArray()
    var secondRuneArray = secondString.toRuneArray()
    if (firstRuneArray == secondRuneArray) {
        return 0
    }

    var finalFirstArray = firstRuneArray
    var finalSecondArray = secondRuneArray
    if (firstRuneArray.size > secondRuneArray.size) {
        finalFirstArray = secondRuneArray
        finalSecondArray = firstRuneArray
    }

    var firstLength = finalFirstArray.size;
    var secondLength = finalSecondArray.size;
    while (firstLength > 0 && (finalFirstArray[firstLength - 1] == finalSecondArray[secondLength - 1])) {
        firstLength--;
        secondLength--;
    }
    var start = 0;
    while (start < firstLength && (finalFirstArray[start] == finalSecondArray[start])) {
        start++;
    }
    firstLength -= start
    secondLength -= start

    if (firstLength == 0) {
        return secondLength;
    }

    var distanceArray = Array<Int64>(firstLength, repeat: 0)
    var firstCharCodeArray = Array<Rune>(firstLength, repeat: r'0')
    var secondCurrCharCode: Rune
    var result = 0
    var temp = 0;
    var temp2 = 0;
    var index = 0;
    var index2 = 0;

    while (index < firstLength) {
        firstCharCodeArray[index] = finalFirstArray[start + index]
        index++;
        distanceArray[index - 1] = index
    }
    while (index2 < secondLength) {
        secondCurrCharCode = finalSecondArray[start + index2]
        temp = index2
        index2++
        result = index2
        index = 0
        while (index < firstLength) {
            if (secondCurrCharCode == firstCharCodeArray[index]) {
                temp2 = temp
            } else {
                temp2 = temp + 1
            }
            temp = distanceArray[index]
            if (temp > result) {
                if (temp2 > result) {
                    distanceArray[index] = result + 1
                } else {
                    distanceArray[index] = temp2
                }
            } else {
                if (temp2 > temp) {
                    distanceArray[index] = temp + 1
                } else {
                    distanceArray[index] = temp2
                }
            }
            result = distanceArray[index]
            index++;
        }
    }

    return result;
}
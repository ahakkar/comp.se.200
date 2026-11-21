// A

import { describe, test, expect } from 'bun:test'
import difference from '../src/difference.js'

describe('difference', () => {
    
    test("diff is 1", function() {
        expect(difference([2, 1], [2, 3])).toEqual([1])
    })

    test("return [] with null comparison", function () {
        expect(difference(null, [1])).toEqual([])
        expect(difference('abc', ['a'])).toEqual([])
    })
    
    test("return [] with string comparison", function () {
        expect(difference('abc', ['a'])).toEqual([])
    })

    test("test with multiple arrays", function () {
        expect(difference([1, 2, 3, 4], [1], [3])).toEqual([2, 4])
    })

    test("NaN === NaN", function () {
        expect(difference([1, NaN], [NaN])).toEqual([1])
    })

    test("avoids mutating or deep cloning the original array", function () {
        const arr = [3, 1, 2]
        const result = difference(arr, [1])

        expect(result).toEqual([3, 2])
        expect(arr).toEqual([3, 1, 2])
        expect(result).not.toBe(arr)
    })
})
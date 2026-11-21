// A

import { describe, test, expect } from 'bun:test'
import slice from '../src/slice.js'

describe('slice', () => {
    test('last 2 indexes', () => {
        expect(slice([1, 2, 3, 4], 2)).toEqual([3, 4])
    })

    test('middle two indexes', () => {
        expect(slice([1, 2, 3, 4], 1,3)).toEqual([2,3])
    })

    test('size 0 array', () => {
        expect(slice([], 2)).toEqual([])
    })

    test('negative start', () => {
        expect(slice([1, 2, 3, 4], -1)).toEqual([4])
    })

    test('negative end', () => {
        expect(slice([1, 2, 3, 4], null, -1)).toEqual([1,2,3])
    })

    test('negative start and end', () => {
        expect(slice([1, 2, 3, 4, 5], -2, -1)).toEqual([4])
    })

    test('null array returns empty array', () => {
        expect(slice(null, 1)).toEqual([])
    })

    // Fills the array with undefined
    test.failing('too long end, with length check', () => {
        expect(slice([1, 2, 3, 4], 0, 10)).toHaveLength(4)
    })

    test.failing('too long end, with contents check', () => {
        expect(slice([1, 2, 3, 4], 0, 10)).toStrictEqual([1,2,3,4])
    })

    test.each([
        [null, undefined, [1, 2, 3, 4]],
        [undefined, undefined, [1, 2, 3, 4]],
        [-10, undefined, [1, 2, 3, 4]],
        [0, -10, []],                     // end before beginning
        [3, 1, []],                       // start > end
        [5, undefined, []],               // start past length
    ])
    ('slice(arr, %p, %p)', (start, end, expected) => {
        expect(slice([1, 2, 3, 4], start, end)).toStrictEqual(expected)
    })
})
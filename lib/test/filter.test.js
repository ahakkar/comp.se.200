// M

import { describe, test, expect } from 'bun:test'
import filter from '../src/filter.js'

describe('filter', () => {
    
    test('single positive value check, [1] should return [1]', () => {
        expect(filter([1], x => x > 0)).toEqual([1])
    })

    test('positive values check, [1, -1, 2] should return [1, 2]', () => {
        expect(filter([1, -1, 2], x => x > 0)).toEqual([1,2])
    })

    // TODO report as bug on github issue board
    test.failing('return empty when no matches', () => {
        expect(filter([0], x => x < 0)).toEqual([])
    })

    test('keep negative values when checking for negative, [-1] should return [-1]', () => {
        expect(filter([-1], x => x < 0)).toEqual([-1])
    })
    
})
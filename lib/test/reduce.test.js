// M

import { describe, test, expect } from 'bun:test'
import reduce from '../src/reduce.js'

describe('reduce', () => {
  
    // Accumulator given as a parameter
    test('sum of [1,2] with accumulator 0 should be 3', () => {
        expect(reduce([1,2], (sum, n) => sum + n, 0)).toEqual(3)
    })

    // Accumulator not given as parameter
    test('sum of [2,4] without accumulator should be 6', () => {
        expect(reduce([2,4], (sum, n) => sum + n)).toEqual(6)
    })
    
    // Object branch test with accumulator given
    test('sum of object {a: 1, b: 2} should be 3 as accumulator is given', () => {
        expect(reduce({a: 1, b: 2}, (sum, n) => sum + n, 0)).toEqual(3)
    })

    // Object branch test w/o accumulator
    test('sum of object {a: 2, b: 4} should be 6 as accumulator is not given', () => {
        expect(reduce({a: 2, b: 4}, (sum, n) => sum + n)).toEqual(6)
    })
})
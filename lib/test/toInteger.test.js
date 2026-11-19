// M

import { describe, test, expect } from 'bun:test'
import toInteger from '../src/toInteger.js'

describe('toInteger', () => {

    test('1 should return 1', () => {
        expect(toInteger(1)).toEqual(1)
    })

    test('1.4 should return 1', () => {
        expect(toInteger(1.4)).toEqual(1)
    })

    test('1.6 should return 1', () => {
        expect(toInteger(1.6)).toEqual(1)
    })

    test('-1 should return -1', () => {
        expect(toInteger(-1)).toEqual(-1)
    })

    test('-1.4 should return -1', () => {
        expect(toInteger(-1.4)).toEqual(-1)
    })

    test('-1.6 should return -1', () => {
        expect(toInteger(-1.6)).toEqual(-1)
    })

    test('string "1" should return 1', () => {
        expect(toInteger('1')).toEqual(1)
    })

    test('string "-1" should return 1', () => {
        expect(toInteger('-1')).toEqual(-1)
    })

    test('string "aabbcc" should return 0', () => {
        expect(toInteger("aabbcc")).toEqual(0)
    })

    test('null return 0', () => {
        expect(toInteger(null)).toEqual(0)
    })

})
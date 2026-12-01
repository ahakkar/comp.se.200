// M

import { describe, test, expect } from 'bun:test'
import toNumber from '../src/toNumber.js'

describe('toNumber', () => {
    test('converts valid string "1.5" returns 1.5', () => {
        expect(toNumber("1.5")).toEqual(1.5)
    })

    test('string that cannot be converted should be treated as NaN', () => {
        expect(toNumber("aabbcc")).toBeNaN()
    })

    test('valid num 5 should return 5', () => {
        expect(toNumber(5)).toEqual(5)
    })

    test('valid decimal num 1.5 should return 1.5', () => {
        expect(toNumber(1.5)).toEqual(1.5)
    })

    test('empty string should return 0', () => {
        expect(toNumber('')).toEqual(0)
    })

    test('negative value -10 should return -10', () => {
        expect(toNumber(-10)).toEqual(-10)
    })

    test('null should return 0', () => {
        expect(toNumber(null)).toEqual(0)
    })

    test('string in binary should convert correctly "0b1010" returns 10', () => {
        expect(toNumber('0b1010')).toEqual(10)
    })

    test('string in octal should convert correctly "0o12" returns 10', () => {
        expect(toNumber('0o12')).toEqual(10)
    })

    test('string in hexa should convert correctly "0xA" returns 10', () => {
        expect(toNumber('0xA')).toEqual(10)
    })

    test('string in hexa when signed should return NaN', () => {
        expect(toNumber('-0xA')).toBeNaN()
    })

    test('symbol should return NaN', () => {
        expect(toNumber(Symbol('x'))).toBeNaN()
    })

    test('number object should return its numeric value', () => {
        expect(toNumber(new Number(5))).toEqual(5)
    })
})
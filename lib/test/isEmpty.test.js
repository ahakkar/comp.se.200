// M

import { describe, test, expect } from 'bun:test'
import isEmpty from '../src/isEmpty.js'

describe('isEmpty', () => {

    // Null test
    test('null should return true', () => {
        expect(isEmpty(null)).toEqual(true)
    })

    // Array tests
    test('empty array should return true', () => {
        expect(isEmpty([])).toEqual(true)
    })

    test('non-empty array should return false', () => {
        expect(isEmpty([1])).toEqual(false)
    })

    // String tests
    test('empty string should return true', () => {
        expect(isEmpty('')).toEqual(true)
    })

    test('non-empty string should return false', () => {
        expect(isEmpty('aabbcc')).toEqual(false)
    })

    // Object tests
    test('empty object should return true', () => {
        expect(isEmpty({})).toEqual(true)
    })

    test('non-empty object should return false', () => {
        expect(isEmpty({a: 1})).toEqual(false)
    })

    // empty typed array
    test('empty typed array should return true', () => {
    expect(isEmpty(new Uint8Array())).toEqual(true)
    })

    // test protytype
    test('empty prototype should return true', () => {
        function piipaa() {}
        expect(isEmpty(piipaa.prototype)).toEqual(true)
    })

    test('empty Map should return true', () => {
        expect(isEmpty(new Map())).toEqual(true)
    })

    test('empty Set should return true', () => {
        expect(isEmpty(new Set())).toEqual(true)
    })
})
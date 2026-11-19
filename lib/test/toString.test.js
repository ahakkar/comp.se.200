// A

import { describe, test, expect } from 'bun:test'
import toString from '../src/toString.js'

describe('toString', () => {
    test.failing("null returns ''", () => {
        // Jsdoc says '', implementation returns 'null' -> expect to FAIL
        expect(toString(null)).toEqual('')
    })

    test("-0 returns '-0'", () => {
        expect(toString(-0)).toEqual('-0')
    })

    test("[1, 2, 3] returns '1,2,3'", () => {
        expect(toString([1, 2, 3])).toEqual('1,2,3')
    })

    test("'this is a string' returns 'this is a string'", () => {
        expect(toString('this is a string')).toEqual('this is a string')
    })

    test("Symbol('foo') returns 'Symbol(foo)'", () => {
        const sym = Symbol('foo')
        expect(toString(sym)).toEqual("Symbol(foo)")
    })
})
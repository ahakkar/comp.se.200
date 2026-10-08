import { describe, test, expect } from 'bun:test'
import toString from '../src/toString.js'

describe('toString', () => {
    test("null returns ''", () => {
        expect(toString(null)).toEqual('')
    })

    test("-0 returns '-0'", () => {
        expect(toString(-0)).toEqual('-0')
    })

    test("[1, 2, 3] returns '1,2,3'", () => {
        expect(toString([1, 2, 3])).toEqual('1,2,3')
    })
})
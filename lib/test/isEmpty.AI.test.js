// M

import { describe, test, expect } from 'bun:test'
import isEmpty from '../src/isEmpty.js'

// Claude-sonnet-5-5 prompted with giving isEmpty.js code and
// describing that I need unit tests for this function for comparison

describe('isEmpty', () => {

    describe('null and undefined', () => {
        test('null returns true', () => {
            expect(isEmpty(null)).toBe(true)
        })

        test('undefined returns true', () => {
            expect(isEmpty(undefined)).toBe(true)
        })

        test('called without arguments returns true', () => {
            expect(isEmpty()).toBe(true)
        })
    })

    describe('primitives (non-collection values are considered empty)', () => {
        test.each([
            ['true', true],
            ['false', false],
            ['0', 0],
            ['1', 1],
            ['-1', -1],
            ['NaN', NaN],
            ['Infinity', Infinity],
            ['a symbol', Symbol('x')],
            ['a bigint', 10n],
        ])('%s returns true', (_name, value) => {
            expect(isEmpty(value)).toBe(true)
        })
    })

    describe('strings', () => {
        test('empty string returns true', () => {
            expect(isEmpty('')).toBe(true)
        })

        test('non-empty string returns false', () => {
            expect(isEmpty('abc')).toBe(false)
        })

        test('single character string returns false', () => {
            expect(isEmpty('a')).toBe(false)
        })

        test('whitespace-only string returns false', () => {
            expect(isEmpty(' ')).toBe(false)
        })

        test('string "0" returns false', () => {
            expect(isEmpty('0')).toBe(false)
        })

        test('empty String object returns true', () => {
            expect(isEmpty(new String(''))).toBe(true)
        })

        test('non-empty String object returns false', () => {
            expect(isEmpty(new String('abc'))).toBe(false)
        })
    })

    describe('arrays', () => {
        test('empty array returns true', () => {
            expect(isEmpty([])).toBe(true)
        })

        test('array with one element returns false', () => {
            expect(isEmpty([1])).toBe(false)
        })

        test('array with several elements returns false', () => {
            expect(isEmpty([1, 2, 3])).toBe(false)
        })

        test.each([
            ['undefined', [undefined]],
            ['null', [null]],
            ['0', [0]],
            ['empty string', ['']],
            ['empty array', [[]]],
            ['empty object', [{}]],
        ])('array containing only %s returns false (length is what counts)', (_name, arr) => {
            expect(isEmpty(arr)).toBe(false)
        })

        test('sparse array with length > 0 returns false', () => {
            expect(isEmpty(new Array(3))).toBe(false)
        })

        test('array emptied with length = 0 returns true', () => {
            const arr = [1, 2, 3]
            arr.length = 0
            expect(isEmpty(arr)).toBe(true)
        })

        test('array emptied with pop returns true', () => {
            const arr = [1]
            arr.pop()
            expect(isEmpty(arr)).toBe(true)
        })
    })

    describe('arguments objects', () => {
        test('arguments without values returns true', () => {
            const args = (function () { return arguments })()
            expect(isEmpty(args)).toBe(true)
        })

        test('arguments with values returns false', () => {
            const args = (function () { return arguments })(1, 2)
            expect(isEmpty(args)).toBe(false)
        })
    })

    describe('typed arrays and buffers', () => {
        test('empty Uint8Array returns true', () => {
            expect(isEmpty(new Uint8Array(0))).toBe(true)
        })

        test('non-empty Uint8Array returns false', () => {
            expect(isEmpty(new Uint8Array(3))).toBe(false)
        })

        test('empty Float64Array returns true', () => {
            expect(isEmpty(new Float64Array(0))).toBe(true)
        })

        test('non-empty Float64Array returns false', () => {
            expect(isEmpty(new Float64Array([1.5]))).toBe(false)
        })

        test('empty Buffer returns true', () => {
            expect(isEmpty(Buffer.from([]))).toBe(true)
        })

        test('non-empty Buffer returns false', () => {
            expect(isEmpty(Buffer.from('a'))).toBe(false)
        })
    })

    describe('plain objects', () => {
        test('empty object returns true', () => {
            expect(isEmpty({})).toBe(true)
        })

        test('object with one property returns false', () => {
            expect(isEmpty({ a: 1 })).toBe(false)
        })

        test('object whose only property value is undefined returns false', () => {
            expect(isEmpty({ a: undefined })).toBe(false)
        })

        test('object whose only property value is null returns false', () => {
            expect(isEmpty({ a: null })).toBe(false)
        })

        test('object with no prototype and no keys returns true', () => {
            expect(isEmpty(Object.create(null))).toBe(true)
        })

        test('object with no prototype and a key returns false', () => {
            const obj = Object.create(null)
            obj.a = 1
            expect(isEmpty(obj)).toBe(false)
        })

        test('object with only inherited enumerable properties returns true', () => {
            const obj = Object.create({ inherited: 1 })
            expect(isEmpty(obj)).toBe(true)
        })

        test('object with own and inherited properties returns false', () => {
            const obj = Object.create({ inherited: 1 })
            obj.own = 2
            expect(isEmpty(obj)).toBe(false)
        })

        test('object with only a non-enumerable own property returns true', () => {
            const obj = {}
            Object.defineProperty(obj, 'hidden', { value: 1, enumerable: false })
            expect(isEmpty(obj)).toBe(true)
        })

        test('object with only a symbol key returns true (only string keys count)', () => {
            expect(isEmpty({ [Symbol('s')]: 1 })).toBe(true)
        })

        test('property deleted from object makes it empty', () => {
            const obj = { a: 1 }
            delete obj.a
            expect(isEmpty(obj)).toBe(true)
        })

        test('Object.prototype itself returns true', () => {
            expect(isEmpty(Object.prototype)).toBe(true)
        })
    })

    describe('array-like objects', () => {
        test('plain object with length: 0 returns false (not a real collection)', () => {
            expect(isEmpty({ length: 0 })).toBe(false)
        })

        test('plain object with length: 3 returns false', () => {
            expect(isEmpty({ length: 3 })).toBe(false)
        })

        test('jQuery-like object (length 0 and splice) returns true', () => {
            expect(isEmpty({ length: 0, splice() {} })).toBe(true)
        })

        test('jQuery-like object (length 2 and splice) returns false', () => {
            expect(isEmpty({ 0: 'a', 1: 'b', length: 2, splice() {} })).toBe(false)
        })
    })

    describe('Map and Set', () => {
        test('empty Map returns true', () => {
            expect(isEmpty(new Map())).toBe(true)
        })

        test('non-empty Map returns false', () => {
            expect(isEmpty(new Map([['a', 1]]))).toBe(false)
        })

        test('Map emptied with clear returns true', () => {
            const map = new Map([['a', 1]])
            map.clear()
            expect(isEmpty(map)).toBe(true)
        })

        test('empty Set returns true', () => {
            expect(isEmpty(new Set())).toBe(true)
        })

        test('non-empty Set returns false', () => {
            expect(isEmpty(new Set([1]))).toBe(false)
        })

        test('Set emptied with delete returns true', () => {
            const set = new Set([1])
            set.delete(1)
            expect(isEmpty(set)).toBe(true)
        })

        test('Map with a custom own property but no entries still returns true (size counts)', () => {
            const map = new Map()
            map.extra = 1
            expect(isEmpty(map)).toBe(true)
        })
    })

    describe('prototypes', () => {
        test('default function prototype returns true', () => {
            function Foo() {}
            expect(isEmpty(Foo.prototype)).toBe(true)
        })

        test('function prototype with an added property returns false', () => {
            function Foo() {}
            Foo.prototype.bar = 1
            expect(isEmpty(Foo.prototype)).toBe(false)
        })

        test('class prototype with only methods returns true (methods are non-enumerable)', () => {
            class Foo { method() {} }
            expect(isEmpty(Foo.prototype)).toBe(true)
        })
    })

    describe('class instances', () => {
        test('instance with no own properties returns true', () => {
            class Foo { method() {} }
            expect(isEmpty(new Foo())).toBe(true)
        })

        test('instance with an own property returns false', () => {
            class Foo { constructor() { this.a = 1 } }
            expect(isEmpty(new Foo())).toBe(false)
        })
    })

    describe('functions and other object types', () => {
        test('function without own properties returns true', () => {
            expect(isEmpty(function () {})).toBe(true)
        })

        test('function with an own enumerable property returns false', () => {
            const fn = function () {}
            fn.a = 1
            expect(isEmpty(fn)).toBe(false)
        })

        test('function with parameters (length > 0) returns true', () => {
            expect(isEmpty((a, b) => a + b)).toBe(true)
        })

        test('Date returns true', () => {
            expect(isEmpty(new Date())).toBe(true)
        })

        test('RegExp returns true', () => {
            expect(isEmpty(/abc/)).toBe(true)
        })

        test('Error object returns true (message is non-enumerable)', () => {
            expect(isEmpty(new Error('boom'))).toBe(true)
        })

        test('WeakMap returns true', () => {
            expect(isEmpty(new WeakMap())).toBe(true)
        })

        test('WeakSet returns true', () => {
            expect(isEmpty(new WeakSet())).toBe(true)
        })
    })

    describe('general behaviour', () => {
        test('always returns a strict boolean', () => {
            const inputs = [null, undefined, 0, '', 'a', [], [1], {}, { a: 1 }, new Map(), new Set([1])]
            for (const input of inputs) {
                expect(typeof isEmpty(input)).toBe('boolean')
            }
        })

        test('does not mutate the input array', () => {
            const arr = [1, 2, 3]
            isEmpty(arr)
            expect(arr).toEqual([1, 2, 3])
        })

        test('does not mutate the input object', () => {
            const obj = { a: 1, b: { c: 2 } }
            isEmpty(obj)
            expect(obj).toEqual({ a: 1, b: { c: 2 } })
        })

        test('works on frozen empty object', () => {
            expect(isEmpty(Object.freeze({}))).toBe(true)
        })

        test('works on frozen non-empty object', () => {
            expect(isEmpty(Object.freeze({ a: 1 }))).toBe(false)
        })

        test('same input gives the same result on repeated calls', () => {
            const obj = { a: 1 }
            expect(isEmpty(obj)).toBe(isEmpty(obj))
        })

        test('nested empty structures are not considered empty at the top level', () => {
            expect(isEmpty({ a: {} })).toBe(false)
            expect(isEmpty([[]])).toBe(false)
        })
    })
})
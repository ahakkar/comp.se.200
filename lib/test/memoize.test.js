// A

import { describe, test, expect, beforeEach, afterEach, mock } from 'bun:test'
import memoize from '../src/memoize.js'

describe('memoize', () => {
    let obj;
    let other;
    let values;

    beforeEach(() => {
        obj = { 'a': 1, 'b': 2 }
        other = { 'c': 3, 'd': 4 }
        values = memoize(Object.values)
    })

    afterEach(() => {
        memoize.Cache = Map
    })

    test('returns the values of an object', () => {
        expect(values(obj)).toEqual([1, 2])
    })

    test('different object gives a different obj', () => {
        values(obj)
        expect(values(other)).toEqual([3, 4])
    })

    test('returns the cached obj even after object changes', () => {
        values(obj)
        obj.a = 2
        expect(values(obj)).toEqual([1, 2])
    })

    test('cache can be modified directly', () => {
        values(obj)
        values.cache.set(obj, ['a', 'b'])
        expect(values(obj)).toEqual(['a', 'b'])
    })

    test('memoize.Cache can be replaced', () => {
        memoize.Cache = WeakMap
        const weakValues = memoize(Object.values)

        expect(weakValues.cache).toBeInstanceOf(WeakMap)
        expect(weakValues(obj)).toEqual([1, 2])
    })

    test('throw TypeError if resolver is not a func', () => {
        expect(() => memoize(Object.values, 'nope')).toThrow(TypeError)
    })

    test('call func only once for the same key', () => {
        const fn = mock(Object.values)
        const memo = memoize(fn)

        memo(obj)
        memo(obj)

        expect(fn).toHaveBeenCalledTimes(1)
    })

    test('use resolver to build the cache key', () => {
        const fn = mock((a, b) => a + b)
        const memo = memoize(fn, (a, b) => `${a},${b}`)

        expect(memo(1, 2)).toBe(3)
        expect(memo(1, 5)).toBe(6)
        expect(memo(1, 2)).toBe(3)
        expect(fn).toHaveBeenCalledTimes(2)
    })
})
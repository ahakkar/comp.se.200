// A

import { describe, test, expect, beforeEach } from 'bun:test'
import get from '../src/get.js'

describe('get', () => {
    let obj;

    beforeEach(() => {
        obj = {
            'a': [
                { 'b': {
                    'c': 3
                    }
                }
                ]
            }; 
        })

    test("get 3 from c", function() {
        expect(get(obj, 'a[0].b.c')).toEqual(3)
    })

    test("get 3", function() {
        expect(get(obj, ['a', '0', 'b', 'c'])).toEqual(3)
    })

    test("get default", function() {
        expect(get(obj, 'a.b.c', 'default')).toEqual('default')
    })

    test("get 3 with default", function() {
        expect(get(obj, 'a[0].b.c', 'default')).toEqual(3)
    })

    test("returns default when object is null or undefined", function () {
        expect(get(null, 'a.b', 'default')).toEqual('default')
    })

    test("returns default when object is undefined", function () {
        expect(get(undefined, 'a.b', 'default')).toEqual('default')
    })

    test("only undefined triggers default", function () {
        obj.a[0].b.c = null
        
        expect(get(obj, 'a[0].b.c', 'default')).toBeNull()
    })
})
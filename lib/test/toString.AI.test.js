import { describe, expect, test } from 'bun:test'
import toString from '../src/toString.js'

// Claude Opus 5.5 high one shot prompt:
// Bun is used as env, write comprehensive tests for this lodash-style 
// js function please, only toString must be tested.
// [copypasted toString, isSymbol, getTag code]

describe('toString', () => {
  describe('documented examples', () => {
    test.failing('toString(null) => ""', () => {
      expect(toString(null)).toBe('')
    })

    test('toString(-0) => "-0"', () => {
      expect(toString(-0)).toBe('-0')
    })

    test('toString([1, 2, 3]) => "1,2,3"', () => {
      expect(toString([1, 2, 3])).toBe('1,2,3')
    })
  })

  describe('nullish values', () => {
    test.failing('returns an empty string for `null`', () => {
      expect(toString(null)).toBe('')
    })

    test.failing('returns an empty string for `undefined`', () => {
      expect(toString(undefined)).toBe('')
    })

    test.failing('returns an empty string when called with no arguments', () => {
      expect(toString()).toBe('')
    })
  })

  describe('strings', () => {
    test.each([
      ['empty string', ''],
      ['plain string', 'abc'],
      ['whitespace', '  \t\n '],
      ['numeric string', '0'],
      ['negative zero string', '-0'],
      ['"null" string', 'null'],
      ['"undefined" string', 'undefined'],
      ['unicode / emoji', 'héllo 🌍 世界'],
      ['string with commas', 'a,b,c'],
    ])('returns %s unchanged', (_label, value) => {
      expect(toString(value)).toBe(value)
    })

    test('returns a primitive for `String` objects', () => {
      const result = toString(new String('abc'))
      expect(result).toBe('abc')
      expect(typeof result).toBe('string')
    })

    test('returns a primitive for an empty `String` object', () => {
      expect(toString(Object(''))).toBe('')
    })
  })

  describe('numbers', () => {
    test.each([
      [0, '0'],
      [1, '1'],
      [-1, '-1'],
      [42, '42'],
      [3.14, '3.14'],
      [-2.5, '-2.5'],
      [0.1 + 0.2, '0.30000000000000004'],
      [1e21, '1e+21'],
      [1e-7, '1e-7'],
      [Number.MAX_SAFE_INTEGER, '9007199254740991'],
      [Number.MIN_SAFE_INTEGER, '-9007199254740991'],
      [Number.MAX_VALUE, '1.7976931348623157e+308'],
      [Number.MIN_VALUE, '5e-324'],
      [Number.EPSILON, '2.220446049250313e-16'],
      [0x1f, '31'],
      [0o17, '15'],
      [0b101, '5'],
    ])('converts %p to %p', (value, expected) => {
      expect(toString(value)).toBe(expected)
    })

    test('converts `NaN`', () => {
      expect(toString(NaN)).toBe('NaN')
    })

    test('converts `Infinity` and `-Infinity`', () => {
      expect(toString(Infinity)).toBe('Infinity')
      expect(toString(-Infinity)).toBe('-Infinity')
    })

    test('converts `Number` objects', () => {
      expect(toString(new Number(5))).toBe('5')
      expect(toString(Object(NaN))).toBe('NaN')
    })
  })

  describe('sign of zero', () => {
    test('preserves the sign of `-0`', () => {
      expect(toString(-0)).toBe('-0')
    })

    test('preserves the sign of `-0` produced by arithmetic', () => {
      expect(toString(0 * -1)).toBe('-0')
      expect(toString(-1 / Infinity)).toBe('-0')
      expect(toString(Math.round(-0.4))).toBe('-0')
    })

    test('does not add a sign to `+0`', () => {
      expect(toString(0)).toBe('0')
      expect(toString(+0)).toBe('0')
    })

    test('preserves the sign of `-0` in `Number` objects', () => {
      expect(toString(Object(-0))).toBe('-0')
      expect(toString(Object(0))).toBe('0')
    })

    test('preserves the sign of `-0` inside arrays', () => {
      expect(toString([-0])).toBe('-0')
      expect(toString([0, -0, 0])).toBe('0,-0,0')
      expect(toString([Object(-0)])).toBe('-0')
    })

    test('preserves the sign of `-0` inside nested arrays', () => {
      expect(toString([[-0]])).toBe('-0')
      expect(toString([1, [2, [-0]]])).toBe('1,2,-0')
    })

    test('does not treat the string "0" or "-0" specially', () => {
      expect(toString('0')).toBe('0')
      expect(toString('-0')).toBe('-0')
    })

    test('does not treat objects that stringify to "0" as `-0`', () => {
      expect(toString({ toString: () => '0' })).toBe('0')
    })
  })

  describe('bigints', () => {
    test('converts non-zero bigints', () => {
      expect(toString(10n)).toBe('10')
      expect(toString(-10n)).toBe('-10')
      expect(toString(2n ** 64n)).toBe('18446744073709551616')
    })

    test.failing('converts `0n` without throwing', () => {
      expect(() => toString(0n)).not.toThrow()
      expect(toString(0n)).toBe('0')
    })

    test('converts bigints inside arrays', () => {
      expect(toString([1n, 2n])).toBe('1,2')
    })
  })

  describe('booleans', () => {
    test('converts primitive booleans', () => {
      expect(toString(true)).toBe('true')
      expect(toString(false)).toBe('false')
    })

    test('converts `Boolean` objects', () => {
      expect(toString(new Boolean(true))).toBe('true')
      expect(toString(new Boolean(false))).toBe('false')
    })
  })

  describe('symbols', () => {
    test('converts a symbol with a description', () => {
      expect(toString(Symbol('a'))).toBe('Symbol(a)')
    })

    test('converts a symbol without a description', () => {
      expect(toString(Symbol())).toBe('Symbol()')
    })

    test('converts a symbol with an empty description', () => {
      expect(toString(Symbol(''))).toBe('Symbol()')
    })

    test('converts well-known symbols', () => {
      expect(toString(Symbol.iterator)).toBe('Symbol(Symbol.iterator)')
      expect(toString(Symbol.toPrimitive)).toBe('Symbol(Symbol.toPrimitive)')
    })

    test('converts registered (global) symbols', () => {
      expect(toString(Symbol.for('shared'))).toBe('Symbol(shared)')
    })

    test('converts wrapped symbol objects', () => {
      expect(toString(Object(Symbol('a')))).toBe('Symbol(a)')
    })

    test('does not throw for symbols (unlike template literals)', () => {
      expect(() => `${Symbol('a')}`).toThrow(TypeError)
      expect(() => toString(Symbol('a'))).not.toThrow()
    })

    test('converts symbols inside arrays', () => {
      expect(toString([Symbol('a')])).toBe('Symbol(a)')
      expect(toString([1, Symbol('b'), 3])).toBe('1,Symbol(b),3')
      expect(toString([[Symbol('c')]])).toBe('Symbol(c)')
      expect(toString([Object(Symbol('d'))])).toBe('Symbol(d)')
    })
  })

  describe('arrays', () => {
    test('returns an empty string for an empty array', () => {
      expect(toString([])).toBe('')
    })

    test('converts a single-element array', () => {
      expect(toString([1])).toBe('1')
      expect(toString(['a'])).toBe('a')
    })

    test('converts arrays of mixed primitives', () => {
      expect(toString([1, 'a', true, false, NaN, Infinity])).toBe('1,a,true,false,NaN,Infinity')
    })

    test('treats `null` and `undefined` elements as empty strings', () => {
      expect(toString([null])).toBe('')
      expect(toString([undefined])).toBe('')
      expect(toString([1, null, 2, undefined, 3])).toBe('1,,2,,3')
      expect(toString([null, undefined])).toBe(',')
    })

    test('treats holes in sparse arrays as empty strings', () => {
      // eslint-disable-next-line no-sparse-arrays
      expect(toString([1, , 3])).toBe('1,,3')
      expect(toString(new Array(3))).toBe(',,')
    })

    test('flattens nested arrays', () => {
      expect(toString([1, [2, 3]])).toBe('1,2,3')
      expect(toString([1, [2, [3, [4]]]])).toBe('1,2,3,4')
      expect(toString([[]])).toBe('')
      expect(toString([[], []])).toBe(',')
      expect(toString([[null], [undefined]])).toBe(',')
    })

    test('converts object elements using their own string conversion', () => {
      expect(toString([{}])).toBe('[object Object]')
      expect(toString([{ toString: () => 'x' }, { toString: () => 'y' }])).toBe('x,y')
    })

    test('keeps commas that are part of string elements', () => {
      expect(toString(['a,b', 'c'])).toBe('a,b,c')
    })

    test('handles deeply nested arrays', () => {
      let nested = [1]
      for (let i = 0; i < 1000; i++) {
        nested = [nested]
      }
      expect(toString(nested)).toBe('1')
    })

    test('handles large flat arrays', () => {
      const large = Array.from({ length: 10000 }, (_, i) => i)
      expect(toString(large)).toBe(large.join(','))
    })

    test('does not mutate the input array', () => {
      const input = [1, -0, null, [2, Symbol('s')], undefined]
      const snapshot = [...input]
      toString(input)
      expect(input).toHaveLength(snapshot.length)
      input.forEach((item, i) => expect(Object.is(item, snapshot[i])).toBe(true))
    })

    test('ignores non-index properties on arrays', () => {
      const array = [1, 2]
      array.extra = 'ignored'
      expect(toString(array)).toBe('1,2')
    })

    test('ignores an overridden `toString` on the array itself', () => {
      const array = [1, 2]
      array.toString = () => 'custom'
      // `value.map` returns a fresh array, so the override is bypassed.
      expect(toString(array)).toBe('1,2')
    })
  })

  describe('array-like and other collections', () => {
    test('uses native conversion for typed arrays (not treated as arrays)', () => {
      expect(toString(new Uint8Array([1, 2, 3]))).toBe('1,2,3')
    })

    test('uses native conversion for `arguments` objects', () => {
      const args = (function () {
        return arguments
      })(1, 2, 3)
      expect(toString(args)).toBe('[object Arguments]')
    })

    test('uses native conversion for Map and Set', () => {
      expect(toString(new Map([[1, 2]]))).toBe('[object Map]')
      expect(toString(new Set([1, 2]))).toBe('[object Set]')
    })
  })

  describe('objects', () => {
    test('converts plain objects', () => {
      expect(toString({})).toBe('[object Object]')
      expect(toString({ a: 1 })).toBe('[object Object]')
    })

    test('uses a custom `toString` method', () => {
      expect(toString({ toString: () => 'custom' })).toBe('custom')
    })

    test('uses a class `toString` method', () => {
      class Point {
        constructor(x, y) {
          this.x = x
          this.y = y
        }
        toString() {
          return `(${this.x}, ${this.y})`
        }
      }
      expect(toString(new Point(1, 2))).toBe('(1, 2)')
    })

    test('prefers `Symbol.toPrimitive` with the "string" hint', () => {
      const hints = []
      const value = {
        [Symbol.toPrimitive](hint) {
          hints.push(hint)
          return hint === 'string' ? 'as-string' : 99
        },
      }
      expect(toString(value)).toBe('as-string')
      expect(hints[0]).toBe('string')
    })

    test('prefers `toString` over `valueOf`', () => {
      expect(toString({ toString: () => 'str', valueOf: () => 1 })).toBe('str')
    })

    test('respects `Symbol.toStringTag`', () => {
      expect(toString({ [Symbol.toStringTag]: 'Custom' })).toBe('[object Custom]')
    })

    test('converts dates using `Date#toString`', () => {
      const date = new Date(2020, 0, 1)
      expect(toString(date)).toBe(date.toString())
    })

    test('converts invalid dates', () => {
      expect(toString(new Date(NaN))).toBe('Invalid Date')
    })

    test('converts regular expressions', () => {
      expect(toString(/abc/gi)).toBe('/abc/gi')
    })

    test('converts errors', () => {
      expect(toString(new Error('boom'))).toBe('Error: boom')
      expect(toString(new TypeError('bad'))).toBe('TypeError: bad')
    })

    test('converts functions to their source text', () => {
      function named(a, b) {
        return a + b
      }
      expect(toString(named)).toBe(named.toString())
      expect(toString(named)).toContain('function named')
    })

    test('converts class constructors to their source text', () => {
      class Foo {}
      expect(toString(Foo)).toBe(Foo.toString())
    })

    test('throws for objects with no primitive conversion', () => {
      expect(() => toString(Object.create(null))).toThrow(TypeError)
    })

    test('propagates errors thrown by a custom `toString`', () => {
      const value = {
        toString() {
          throw new Error('nope')
        },
      }
      expect(() => toString(value)).toThrow('nope')
    })
  })

  describe('return type', () => {
    const values = [
      'a', '', 0, -0, 1, NaN, Infinity, 10n, true, false,
      Symbol('s'), Object(Symbol('s')), [], [1, [2]], {}, new Date(0), /x/, () => {},
      new String('s'), new Number(1), new Boolean(false), null, undefined,
    ]

    test.each(values.map((v, i) => [i, v]))('always returns a primitive string (case #%d)', (_i, value) => {
      expect(typeof toString(value)).toBe('string')
    })
  })
})
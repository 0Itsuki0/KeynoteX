//
//  Indirect.swift
//  KeynoteX
//

import Foundation

/// Stores its value out of line, so a struct can (indirectly) contain itself.
///
/// The box is immutable; setting `wrappedValue` swaps in a new box, so copies never share
/// mutations (value semantics).
@propertyWrapper
public struct Indirect<Value> {
    private var storage: IndirectStorage<Value>

    public init(wrappedValue: Value) {
        storage = IndirectStorage(wrappedValue)
    }

    public var wrappedValue: Value {
        get { storage.value }
        set { storage = IndirectStorage(newValue) }
    }
}

final class IndirectStorage<Value> {
    let value: Value
    init(_ value: Value) { self.value = value }
}

extension IndirectStorage: Sendable where Value: Sendable {}

extension Indirect: Sendable where Value: Sendable {}

extension Indirect: Equatable where Value: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.wrappedValue == rhs.wrappedValue
    }
}

extension Indirect: Hashable where Value: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(wrappedValue)
    }
}

extension Indirect: Decodable where Value: Decodable {
    public init(from decoder: Decoder) throws {
        self.init(wrappedValue: try Value(from: decoder))
    }
}

extension Indirect: Encodable where Value: Encodable {
    public func encode(to encoder: Encoder) throws {
        try wrappedValue.encode(to: encoder)
    }
}

// Optional wrapped values: a missing key decodes to nil, and nil is omitted when encoding,
// matching how a plain optional property is coded.
extension KeyedDecodingContainer {
    public func decode<T: Decodable>(_: Indirect<T?>.Type, forKey key: Key) throws -> Indirect<T?> {
        Indirect(wrappedValue: try decodeIfPresent(T.self, forKey: key))
    }
}

extension KeyedEncodingContainer {
    public mutating func encode<T: Encodable>(_ value: Indirect<T?>, forKey key: Key) throws {
        try encodeIfPresent(value.wrappedValue, forKey: key)
    }
}

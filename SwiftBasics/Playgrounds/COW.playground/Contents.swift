import UIKit

var greeting = "Hello, playground"

//COW:
//Swift arrays have value semantics like Structs
var array1 = [1, 2, 3, 4]
var array2 = array1
print("After assigning, it still shares same memory until COW activates")

//Semantics meanse Behaviour of its own
//Value symantics meanse Value behaviour of its
//Swift arrays have value semantics. It behaves independently with its own value.

//But Swift doesn't necessarily copy the entire array's memory immediately.
//
//It uses Copy-on-Write (CoW):
//1. Both arrays can initially share underlying storage. - Refer Resources image
//2. When one is modified, Swift makes a copy if necessary.
//3. Each array continues behaving independently.
print(array1.withUnsafeBufferPointer { $0.baseAddress! })
print(array2.withUnsafeBufferPointer { $0.baseAddress! })
array2.append(5)

print("After appending, array modified - Cpoy on Write gets activated")
print(array1.withUnsafeBufferPointer { $0.baseAddress! })
print(array2.withUnsafeBufferPointer { $0.baseAddress! })

print(array1) // [1, 2, 3, 4]
print(array2) // [1, 2, 3, 4, 5]

/*Swift collections use Copy-on-Write (CoW) to avoid unnecessary copying.
 - Array, Dictionary, Set, and String are value types (structs).
 - Internally, they can use shared storage (typically heap-allocated buffers) to hold their data.
 - When you assign one collection to another, they can initially share the same storage.
 - When either copy is modified, Swift creates separate storage if the storage is shared.
 */

/*
 Remember: Value semantics provide independent behavior; CoW is the optimization that makes copying efficient. Not every struct uses CoW.
 */

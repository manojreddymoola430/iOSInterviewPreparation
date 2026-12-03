/*iOS interview Preparation:
* === equal means object Identity, so on classes you can do object identification but on structs you can not do it.
 // There are 2 differtn types of storgaes there and one is Stack and other is HEAP
* Structs are usally stored in stack and classes gets stroed in Heap
 // Structs are theread safe because an app can run on multi theread environment and each thread can hold its own Struct or can copy so no shared access problems occur but Classes are stroed on HEAP and its a common HEAP across the app memory so with classes you can get shared access problems.
 Structs are COW (copy on write)
* ```swift
 */
struct Person {
    let name: String
    let age: Int
}
let person1 = Person(name: "xyz", age: 20)
let person2 = person1

//if(person1 === person2)
//{
//    
//}
//Argument type 'Person' expected to be an instance of a class or class-constrained type
//throws an error as its a structure but same works wit class, so Struct has no object Identification
/*
Struct vs Class – let and var behavior
Struct (Value Type)
- When you declare a struct instance using let, the entire instance becomes immutable.
- You cannot modify any of its stored properties, even if those properties are declared using var.
- To modify its properties, the struct instance itself must be declared using var.
Class (Reference Type)
- When you declare a class instance using let, the reference cannot be reassigned to another object.
- However, you can still modify the object's properties declared with var.
- This is because let makes the reference constant, not the underlying object immutable.
 */
// STRUCT
struct PersonStruct {
    var name = "John"
}

let p1 = PersonStruct()

// p1.name = "David"  // ERROR: Cannot modify
                           // because person1 is a constant

var p2 = PersonStruct()
p2.name = "David"     // Allowed


// CLASS
class PersonClass {
    var name = "John"
}

let person3 = PersonClass()

person3.name = "David"     // Allowed!

// person3 = PersonClass() // ERROR: Cannot reassign
                           // because person3 is a constant

import UIKit

var greeting = "Hello, playground"

//In Swift optionals has 2 things one is none(nil) or some(value exists)
//Wrapped is a generic type parameter, not a specific Swift type.
//When you write Optional<String>, Wrapped becomes String.

//When you write Optional<Int>, Wrapped becomes Int.
//enum Optional<Wrapped> {
//    case none
//    case some(Wrapped)
//}

let name: String? = .some("John")
let emptyName: String? = .none

var name2: Optional<String> = "John"
var age: Optional<Int> = 30
var price: Optional<Double> = 99.99

func validateAge(age:Int?) -> Bool {
    // If let keeps the unwrapped value only to that block
    // `validAge` is accessible only within the scope of this if statement.
    if let validAge = age {
    let isValid = validAge > 18 ? true : false // simplyfy validAge > 18
       return isValid
    }
    return false
}

func guardLetUserAge(age:Int?) -> Bool
{
    // `guard let` unwraps the optional and makes the value available
    // throughout the remaining scope of the function.
    // validAge available after the guard also
    // It guards and exits early if the optional is nil.
    guard let validAge = age else { return false }
    return validAge > 18
}

validateAge(age: 30)
validateAge(age: nil)

guardLetUserAge(age: 30)
guardLetUserAge(age: nil)
/*A type parameter is a placeholder for a data type that you provide when using a generic.

Think of it like a normal function parameter, but instead of accepting a value,
 it accepts a type.
 
 func greet(name: String) {
     print(name)
 }
 greet(name: "John")
 Here, name is a value parameter that receives a String value.
 
 
 Here, Wrapped is a type parameter. It gets replaced by the actual type when you use Optional.
 Optional<String>  // Wrapped = String
 */

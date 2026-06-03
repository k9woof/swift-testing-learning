import UIKit

// basic examples of common swift syntax for reference
// also basic descriptions of where to use/not use certain components

// var/let for variable/constant, has traditional operations like count etc
// and private/public, static

//enum
enum test {
	case test1, test2, test3
}
var testVar = test.test1
testVar = .test2

// type annotation
// : String, : Int, : Bool, : Double

// use \(variable) for using variable within string

// array, dict, set
var array: [String] = ["test1", "test2", "test3"]
var dict: [String: String] = ["test1": "value1", "test2": "value2"]
var set: Set<String> = ["test1", "test2", "test3"]

// empty
var emptyArray: [String] = [String]()

// optional
var optionalString: String? = "test"

// if (traditional bops for comparison, or operators, or both)
let testScore = 10
if testScore > 5 {
	print(testScore)
} else {
	print("test")
}

// if let
// need to find out? check, for optionals
// be weary about shadowing
let testOpp = [
	"test": "test",
	"test1": "test1"
]
if let test =  testOpp["test"] {
	print("test")
}

//guard let (much the same as if let)
func printvar(of number: Int?) {
	guard let number = number else {
		print("test")
		return
	}
}

// switch, default
var switchTest: test = test.test1
switch switchTest {
case .test1:
	print("test1")
case .test2:
	print("test2")
case .test3:
	print("test3")
}

// condops
let testInt: Int = 10
print(testInt > 5 ? "greater" : "less")

// for, can use break
let testEnum = [test.test1, test.test2, test.test3]
for test in testEnum {
	print(test)
}

// while
while false {
	print("test")
}

// functions (can use throws -> err, and do {} catch {})
// empty functions can be used with void etc
// can be private, mutating (when inside struct) (to change internal properties)
func testFunc(test: test) -> String {
	print(test)
	return "bad"
}

testFunc(test: .test1)

// struct (complex data type)
// classes have similar syntax
// classes can have inheritance obv, and override etc
struct testStruct {
	
	let const: String
	var var1: Int
	
	func test() {
		print("test")
	}
	
	// get/set
	var getterSetter: String {
		get {
			const
		} set {
			const
		}
	}
	
	// willset/didset
	var willdidset = [String]() {
		willSet {
			print("test")
		}
		
		didSet {
			print("test")
		}
	}
}

struct testStruct2 {
	let test: String
	let test2: String
	
	init(test: String, test2: String) {
		self.test = test
		self.test2 = test2
	}
}

let testStructVar = testStruct2(test: "test", test2: "test2")

//protocol (expectance), (some) Equatable is a protocol (opque returns hide info)
//conforming types must implement what is given
protocol testProtocol {
	var test: String { get set }
}

// extension
// used to extend types/structs etc
// can be used to extend protocols - can extend many types at once
extension String {
	func test() {
		print("test")
	}
}

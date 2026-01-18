

// class ExampleClass{
// constructor() {
//     if (true) {
//         var x = 10;
//     }
//     console.log(x);
//
//     if (true) {
//         let y = 20;
//     }
//     console.log(y);
// }
//     printVariable() {
//         console.log(x); // 10
//         console.log(y); // ReferenceError: y is not defined
//     }
// }
// const exampleInstance = new ExampleClass();
// exampleInstance.printVariable();

let k; // declaration
k = 30; // definition/initialization => first time assignment


function variableCheck(status){
    if(status === true){
        var j = 30
        let i = 20

        var j = 100  // var allows redeclaration within the same scope, let doesnt allow redeclaration in the same scope
        // let i = 333

        i = 333

        console.log(i)
    }
    console.log(j) // var has a global scope, let dont
}

variableCheck(true)

const hello = (status) => {

    var a = 1 // declaration (var a) + initialization or defining (a = 1)
                       // first assignment is always called initialization or definition
    let b = 2

    var a = 3
    var c; // declared, not defined or not initialized => undefined
    // let b = 4
    b = 4  // reassignment is allowed for let

    console.log(a)
    console.log(b)
    console.log(c)
}

hello(true)
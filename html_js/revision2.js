// for(let i = 1; i <= 5; i++){
//     let output = ''
//     for(let j = 1; j <= i; j++){
//         output += j
//     }
//     console.log(output)
// }

// for(let i = 5; i >= 0; i--){
//     let output = ''
//     for(let j = 1; j <= i; j+=1){
//         output+=j
//     }
//     console.log(output)
//
// }

// String.fromCharCode()

// for(let i = 1; i <= 5; i++){
//     let output = ''
//     for(let j = 5; j >= i; j--){
//         output += String.fromCharCode(96 + j).toUpperCase()
//     }
//     console.log(output)
// }

// let string = 'hello'
// let stringArray = string.split('')
// let op = ''
// for (let letter of string){
//     op += letter + ','
// }
//
// stringArray.forEach((value, index, array) => {
//     if (stringArray[index] == 'e'){
//         stringArray[index] = 'j'
//     }
// })
//
// console.log(stringArray)
// console.log(op)


// obj = {
//     name: 'james',
//     place: 'London',
//     team: 'Chelsea'
// }
//
// let output = []
// for (let key in obj){
//     output.push(obj[key])
// }
//
// console.log(output)


// let string = ' hello sir,  how are you '
// console.log(string.replace(' ', '')) //first ' ' replaced
// let stringArray = string.split('')
// // // stringArray.forEach((value, index, array) => {
// // //     if (value == ' '){
// // //         array[index] = ''
// // //     }
// // // })
// let newStringArray = stringArray.filter((value, index, array) => value != ' ')
// let reversed_new_string_array = []
// for(let i = newStringArray.length-1; i >= 0; i--){
//     reversed_new_string_array.push(newStringArray[i])
// }
//
// console.log(reversed_new_string_array.join(''))

let array = [1,2,3,4,5]
// let string = "hello"
// let sliced_array = array.slice(0,1)
// let sliced_string = string.slice(0,1)
// console.log(sliced_array)
// console.log(sliced_string)
// console.log(array)
// console.log(string)

// let spliced_array = array.splice(0, 2, 'a', 'b')
// console.log(spliced_array)
// console.log(array)
// slice is used to take some of the elements while splice is used to replace some elements with other elements

// console.log(newStringArray.join(''))
//
// let array = ['a','b','c']
// array.push('d')
// array.unshift('e', 'f')
// console.log(array)

// let array1 = [1,2,3,4]
// let array2 = [5,6,7,8]
// let array3 = [...array1, ...array2]
// let array4 = array1.concat(array2)
// console.log(array3)
// console.log(array4)

// array = [1,2,3,4,5,6,7,8,9]
// let newArray = array.filter((value) => value % 3 == 0 )
// console.log(newArray)
// let newestArray = newArray.map((value) =>  {
//     return value % 3 == 0 ? value : ''
// } )
// console.log(newestArray)
// console.log(Array.isArray(newestArray))


function Hello(parameter){
    console.log("my name is ", parameter)
}

Hello('Argument')


const name = () => {
    console.log("hello")
}

name()